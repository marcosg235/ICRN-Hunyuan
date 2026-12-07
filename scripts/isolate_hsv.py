from rembg import remove, new_session
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter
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

def enhance_and_square_pad(isolated_rgba, padding_pct=2.0):
    """Square-pads the cropped RGBA image and enhances local contrast for AI 3D gen."""
    alpha = isolated_rgba.getchannel('A')
    mask = alpha.point(lambda p: 255 if p > 200 else 0)
    bbox = mask.getbbox()
    
    if bbox:
        left, top, right, bottom = bbox
        box_w = right - left
        box_h = bottom - top
        
        pad_x = int(box_w * (padding_pct / 100.0))
        pad_y = int(box_h * (padding_pct / 100.0))
        
        img_w, img_h = isolated_rgba.size
        new_left = max(0, left - pad_x)
        new_top = max(0, top - pad_y)
        new_right = min(img_w, right + pad_x)
        new_bottom = min(img_h, bottom + pad_y)
        
        cropped = isolated_rgba.crop((new_left, new_top, new_right, new_bottom))
    else:
        cropped = isolated_rgba

    # 1. Enforce Square Canvas (Zero-pad the shorter side symmetrically)
    w, h = cropped.size
    max_dim = max(w, h)
    square_img = Image.new("RGBA", (max_dim, max_dim), (255, 255, 255, 0))
    paste_x = (max_dim - w) // 2
    paste_y = (max_dim - h) // 2
    square_img.paste(cropped, (paste_x, paste_y), cropped)

    # 2. Enhance Local Contrast & Edge Acutance for Matte PLA
    rgb_part = square_img.convert("RGB")
    enhancer = ImageEnhance.Contrast(rgb_part)
    enhanced_rgb = enhancer.enhance(1.15) # Boost contrast by 15%
    sharpened_rgb = enhanced_rgb.filter(ImageFilter.UnsharpMask(radius=2, percent=120, threshold=3))
    
    # Recombine with original alpha mask
    r, g, b = sharpened_rgb.split()
    final_rgba = Image.merge("RGBA", (r, g, b, square_img.getchannel('A')))
    return final_rgba

def process_single_image(input_file, session, bg_color, base_out_dir, padding_pct, ticks):
    """Processes physical print images using IS-Net, dynamic component filtering, square padding, and contrast enhancement."""
    new_ext = ".png" if bg_color.lower() == "transparent" else input_file.suffix
    new_filename = f"isolated_{input_file.stem}{new_ext}"
    output_path = base_out_dir / new_filename

    # 1. Load full RGB color image
    img = Image.open(input_file)
    w, h = img.size
    
    init_res = f"{w}x{h}"
    dpi_meta = img.info.get("dpi")
    init_ppi = f"{int(dpi_meta[0])}x{int(dpi_meta[1])}" if dpi_meta else "Unknown"

    # 2. AI Isolation using full color data with IS-Net
    isolated_rgba = remove(img, session=session)
    
    # Extract alpha mask as a NumPy array for OpenCV connected component analysis
    alpha_channel = np.array(isolated_rgba.split()[-1])
    _, binary_mask = cv2.threshold(alpha_channel, 200, 255, cv2.THRESH_BINARY)

    # 3. Dynamic Component Filtering (Discards toolhead, gantry, and frame trim)
    num_labels, labels, stats, centroids = cv2.connectedComponentsWithStats(binary_mask)

    best_label = -1
    max_score = -1

    for i in range(1, num_labels):
        area = stats[i, cv2.CC_STAT_AREA]
        cx, cy = centroids[i]
        
        # Rule A: Discard noise
        if area < 200:
            continue
            
        # Rule B: Discard top 35% (Toolhead / Gantry zone)
        if cy < (h * 0.35):
            continue
            
        # Rule C: Discard extreme outer edges (printer frame trim)
        if cx < (w * 0.1) or cx > (w * 0.9):
            continue

        # Score candidates favoring size and proximity to center
        center_penalty = abs(cx - (w / 2))
        score = area - (center_penalty * 0.5)
        
        if score > max_score:
            max_score = score
            best_label = i

    # 4. Apply dynamic crop based on the selected valid component
    if best_label != -1:
        clean_mask = np.where(labels == best_label, 255, 0).astype(np.uint8)
        coords = cv2.findNonZero(clean_mask)
        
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
            print(f"Warning: Component found but coordinates invalid for {input_file.name}. Using standard bbox.")
            bbox = isolated_rgba.getbbox()
            if bbox:
                isolated_rgba = isolated_rgba.crop(bbox)
    else:
        print(f"Warning: Dynamic filter found no valid part in {input_file.name}. Falling back to standard bbox.")
        bbox = isolated_rgba.getbbox()
        if bbox:
            isolated_rgba = isolated_rgba.crop(bbox)

    # 5. Apply Square Padding and Sharpening Enhancement for Hunyuan3D
    isolated_rgba = enhance_and_square_pad(isolated_rgba, padding_pct=padding_pct)

    final_res = f"{isolated_rgba.width}x{isolated_rgba.height}"
    final_ppi = init_ppi

    # 6. Post-Isolation Grayscale Conversion
    r, g, b, alpha = isolated_rgba.split()
    gray_base = Image.merge("RGB", (r, g, b)).convert("L")
    gray_rgba = Image.merge("RGBA", (gray_base, gray_base, gray_base, alpha))

    # 7. Background & Save Logic
    if bg_color.lower() == "transparent":
        if ticks:
            gray_rgba = add_pixel_ruler(gray_rgba)
        gray_rgba.save(output_path, dpi=dpi_meta if dpi_meta else (72, 72))
    else:
        color_rgb = (255, 255, 255, 255) if bg_color.lower() == "white" else (0, 0, 0, 255)
        background = Image.new("RGBA", gray_rgba.size, color_rgb)
        final_image = Image.alpha_composite(background, gray_rgba)
        
        if ticks:
            final_image = add_pixel_ruler(final_image)

        final_image.convert("RGB").save(output_path, dpi=dpi_meta if dpi_meta else (72, 72))

    print(f"Success: {input_file.name} -> {output_path} | Res: {init_res} -> {final_res}")
    
    return {
        "Filename": input_file.name,
        "Initial_Resolution": init_res,
        "Final_Resolution": final_res,
        "Initial_PPI": init_ppi,
        "Final_PPI": final_ppi
    }

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Batch isolate physical prints with IS-Net, dynamic component filtering, square padding, and unsharp masking.")
    parser.add_argument("input_path", help="Path to a single image file OR a directory of images")
    parser.add_argument("--bg", default="white", choices=["white", "black", "transparent"])
    parser.add_argument("-o", "--outdir", default=None)
    parser.add_argument("--pad", type=float, default=2.0, help="Padding percentage around the detected object (default: 2.0)")
    parser.add_argument("--ticks", action="store_true")
    parser.add_argument("--log", type=str, default="crop_log.csv", help="Name of the CSV log file")
    
    args = parser.parse_args()
    target_path = Path(args.input_path)
    
    if args.outdir:
        base_out_dir = Path(args.outdir)
        base_out_dir.mkdir(parents=True, exist_ok=True)
    else:
        base_out_dir = target_path if target_path.is_dir() else target_path.parent
        
    log_file = base_out_dir / args.log
    
    print("Loading AI Model (isnet-general-use)...")
    active_session = new_session("isnet-general-use")
    
    file_exists = log_file.exists() and log_file.stat().st_size > 0
    with open(log_file, mode='a', newline='') as f:
        writer = csv.writer(f)
        if not file_exists:
            writer.writerow(["Filename", "Initial_Resolution", "Final_Resolution", "Initial_PPI", "Final_PPI"])
            
        start_time = time.time()
        
        if target_path.is_file():
            stats = process_single_image(target_path, active_session, args.bg, base_out_dir, args.pad, args.ticks)
            if stats:
                writer.writerow([stats["Filename"], stats["Initial_Resolution"], stats["Final_Resolution"], stats["Initial_PPI"], stats["Final_PPI"]])
                
        elif target_path.is_dir():
            valid_extensions = {".jpg", ".jpeg", ".png", ".webp"}
            image_files = [f for f in target_path.iterdir() if f.suffix.lower() in valid_extensions]
            
            print(f"Found {len(image_files)} images in directory. Processing...")
            for img_file in image_files:
                stats = process_single_image(img_file, active_session, args.bg, base_out_dir, args.pad, args.ticks)
                if stats:
                    writer.writerow([stats["Filename"], stats["Initial_Resolution"], stats["Final_Resolution"], stats["Initial_PPI"], stats["Final_PPI"]])
                    
        else:
            print("Error: Input path is neither a valid file nor a directory.")
            
    print(f"Completed in {round(time.time() - start_time, 2)} seconds. Log saved to {log_file}")