from rembg import remove, new_session
from PIL import Image, ImageDraw, ImageFilter, ImageOps, ImageEnhance
from pathlib import Path
import numpy as np
import argparse
import time
import csv
import cv2

def add_pixel_ruler(img):
    draw = ImageDraw.Draw(img)
    width, height = img.size
    
    for x in range(0, width, 100):
        draw.line([(x, 0), (x, 20)], fill="red", width=2)
        draw.text((x + 5, 2), str(x), fill="red")
    for x in range(50, width, 100):
        draw.line([(x, 0), (x, 10)], fill="red", width=1)
        
    for y in range(0, height, 100):
        draw.line([(0, y), (20, y)], fill="red", width=2)
        draw.text((2, y + 5), str(y), fill="red")
    for y in range(50, height, 100):
        draw.line([(0, y), (10, y)], fill="red", width=1)
        
    return img

def enhance_and_square_pad(cropped, rotate="0"):
    rotate_str = str(rotate).lower()
    if rotate_str == "auto":
        if cropped.width > cropped.height:
            cropped = cropped.transpose(Image.ROTATE_270)
    elif rotate_str in ("90", "cw90"):
        cropped = cropped.transpose(Image.ROTATE_270)
    elif rotate_str in ("180", "cw180"):
        cropped = cropped.transpose(Image.ROTATE_180)
    elif rotate_str in ("270", "cw270", "ccw90"):
        cropped = cropped.transpose(Image.ROTATE_90)

    rgba_np = np.array(cropped)
    rgb = rgba_np[:, :, :3]
    alpha = cropped.getchannel('A')

    gray = cv2.cvtColor(rgb, cv2.COLOR_RGB2GRAY)
    gray_pil = Image.fromarray(gray)
    enhancer = ImageEnhance.Contrast(gray_pil)
    natural_gray = enhancer.enhance(1.05)

    r = g = b = natural_gray
    final_rgba = Image.merge("RGBA", (r, g, b, alpha))

    w, h = final_rgba.size
    max_dim = max(w, h)
    square_img = Image.new("RGBA", (max_dim, max_dim), (255, 255, 255, 0))
    paste_x = (max_dim - w) // 2
    paste_y = (max_dim - h) // 2
    square_img.paste(final_rgba, (paste_x, paste_y), final_rgba)

    return square_img

def process_single_image(input_file, session, bg_color, base_out_dir, padding_pct, ticks, rotate, is_calib):
    new_ext = ".png" if bg_color.lower() == "transparent" else input_file.suffix
    new_filename = f"isolated_{input_file.stem}{new_ext}"
    output_path = base_out_dir / new_filename

    img = Image.open(input_file)
    img = ImageOps.exif_transpose(img)
    w, h = img.size
    
    init_res = f"{w}x{h}"

    isolated_rgba = remove(img, session=session)
    alpha_channel = np.array(isolated_rgba.split()[-1])
    _, binary_mask = cv2.threshold(alpha_channel, 10, 255, cv2.THRESH_BINARY)
    
    # SAFETY BUFFER: Dilate raw alpha mask slightly to prevent edge clipping
    safety_kernel = np.ones((7, 7), np.uint8)
    binary_mask = cv2.dilate(binary_mask, safety_kernel, iterations=1)
    
    if is_calib:
        # VERTICAL OPENING FILTER: Sever horizontal/diagonal floor connections 
        # while preserving towering vertical building geometry.
        vertical_kernel = cv2.getStructuringElement(cv2.MORPH_RECT, (3, 35))
        binary_mask = cv2.morphologyEx(binary_mask, cv2.MORPH_OPEN, vertical_kernel)
        
    close_kernel = np.ones((5, 5), np.uint8)
    binary_mask = cv2.morphologyEx(binary_mask, cv2.MORPH_CLOSE, close_kernel)

    num_labels, labels, stats, centroids = cv2.connectedComponentsWithStats(binary_mask)

    best_label = -1
    max_score = 0
    
    for i in range(1, num_labels):
        area = stats[i, cv2.CC_STAT_AREA]
        comp_h = stats[i, cv2.CC_STAT_HEIGHT]
        comp_w = stats[i, cv2.CC_STAT_WIDTH]
        
        # Scoring metric favoring tall vertical components (the building) over flat floor patches
        score = area * (comp_h / max(1, comp_w))
        if score > max_score:
            max_score = score
            best_label = i

    r, g, b, a = isolated_rgba.split()
    a_np = np.array(a)

    if best_label != -1:
        clean_mask = np.where(labels == best_label, 255, 0).astype(np.uint8)
        
        k_size = int(max(w, h) * 0.025)
        k_size = k_size if k_size % 2 == 1 else k_size + 1
        kernel = np.ones((k_size, k_size), np.uint8)
        keep_bubble = cv2.dilate(clean_mask, kernel, iterations=1)
        
        a_np[keep_bubble == 0] = 0
        
        final_alpha = Image.fromarray(a_np)
        isolated_rgba = Image.merge("RGBA", (r, g, b, final_alpha))

        coords = cv2.findNonZero(a_np)
        if coords is not None:
            box_x, box_y, box_w, box_h = cv2.boundingRect(coords)
            
            pad_x = int(box_w * (padding_pct / 100.0))
            pad_y = int(box_h * (padding_pct / 100.0))
            
            new_left = max(0, box_x - pad_x)
            new_top = max(0, box_y - pad_y)
            new_right = min(w, box_x + box_w + pad_x)
            new_bottom = min(h, box_y + box_h + pad_y)
            
            isolated_rgba = isolated_rgba.crop((new_left, new_top, new_right, new_bottom))
    else:
        bbox = isolated_rgba.getbbox()
        if bbox:
            left, top, right, bottom = bbox
            box_w = right - left
            box_h = bottom - top
            pad_x = int(box_w * (padding_pct / 100.0))
            pad_y = int(box_h * (padding_pct / 100.0))
            new_left = max(0, left - pad_x)
            new_top = max(0, top - pad_y)
            new_right = min(w, right + pad_x)
            new_bottom = min(h, bottom + pad_y)
            isolated_rgba = isolated_rgba.crop((new_left, new_top, new_right, new_bottom))

    isolated_rgba = enhance_and_square_pad(isolated_rgba, rotate=rotate)

    final_res = f"{isolated_rgba.width}x{isolated_rgba.height}"

    if bg_color.lower() == "transparent":
        if ticks:
            isolated_rgba = add_pixel_ruler(isolated_rgba)
        isolated_rgba.save(output_path)
    else:
        color_rgb = (255, 255, 255, 255) if bg_color.lower() == "white" else (0, 0, 0, 255)
        background = Image.new("RGBA", isolated_rgba.size, color_rgb)
        final_image = Image.alpha_composite(background, isolated_rgba)
        
        if ticks:
            final_image = add_pixel_ruler(final_image)

        final_image.convert("RGB").save(output_path)

    print(f"Success: {input_file.name} -> {output_path} | Res: {init_res} -> {final_res}")
    
    return {
        "Filename": input_file.name,
        "Initial_Resolution": init_res,
        "Final_Resolution": final_res
    }

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Batch isolate physical prints and remove checkerboard floor planes with --calib.")
    parser.add_argument("input_path", help="Path to a single image file OR a directory of images")
    parser.add_argument("--bg", default="white", choices=["white", "black", "transparent"])
    parser.add_argument("-o", "--outdir", default=None)
    parser.add_argument("--pad", type=float, default=10.0, help="Padding percentage around the detected object (default: 10.0)")
    parser.add_argument("--rotate", type=str, default="0", choices=["0", "90", "180", "270", "auto"])
    parser.add_argument("--ticks", action="store_true")
    parser.add_argument("--log", type=str, default="_logs/crop_log.csv", help="Path to the CSV log file")
    parser.add_argument("--calib", action="store_true", help="Enable vertical structural separation to strip checkerboard floor planes.")
    
    args = parser.parse_args()
    target_path = Path(args.input_path)
    
    if args.outdir:
        base_out_dir = Path(args.outdir)
        base_out_dir.mkdir(parents=True, exist_ok=True)
    else:
        base_out_dir = target_path if target_path.is_dir() else target_path.parent
        
    log_file = Path(args.log)
    log_file.parent.mkdir(parents=True, exist_ok=True)
    
    print("Loading AI Model (isnet-general-use)...")
    active_session = new_session("isnet-general-use")
    
    file_exists = log_file.exists() and log_file.stat().st_size > 0
    with open(log_file, mode='a', newline='') as f:
        writer = csv.writer(f)
        if not file_exists:
            writer.writerow(["Filename", "Initial_Resolution", "Final_Resolution"])
            
        start_time = time.time()
        
        if target_path.is_file():
            stats = process_single_image(target_path, active_session, args.bg, base_out_dir, args.pad, args.ticks, args.rotate, args.calib)
            if stats:
                writer.writerow([stats["Filename"], stats["Initial_Resolution"], stats["Final_Resolution"]])
                
        elif target_path.is_dir():
            valid_extensions = {".jpg", ".jpeg", ".png", ".webp"}
            image_files = sorted([f for f in target_path.iterdir() if f.suffix.lower() in valid_extensions])
            
            print(f"Found {len(image_files)} images in directory. Processing...")
            for img_file in image_files:
                stats = process_single_image(img_file, active_session, args.bg, base_out_dir, args.pad, args.ticks, args.rotate, args.calib)
                if stats:
                    writer.writerow([stats["Filename"], stats["Initial_Resolution"], stats["Final_Resolution"]])
                    
        else:
            print("Error: Input path is neither a valid file nor a directory.")
            
    print(f"Completed in {round(time.time() - start_time, 2)} seconds. Log saved to {log_file}")