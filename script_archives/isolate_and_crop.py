from rembg import remove, new_session
from PIL import Image, ImageDraw
from pathlib import Path
import argparse
import time
import csv
import os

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

def process_single_image(input_file, session, bg_color, base_out_dir, padding_pct, ticks):
    """Processes a single image using an active AI session and returns resolution stats."""
    new_ext = ".png" if bg_color.lower() == "transparent" else input_file.suffix
    new_filename = f"isolated_{input_file.stem}{new_ext}"
    output_path = base_out_dir / new_filename

    # 1. Load full RGB color image
    img = Image.open(input_file)
    
    init_res = f"{img.width}x{img.height}"
    dpi_meta = img.info.get("dpi")
    init_ppi = f"{int(dpi_meta[0])}x{int(dpi_meta[1])}" if dpi_meta else "Unknown"

    # 2. AI Isolation using full color data
    isolated_rgba = remove(img, session=session)
    
    # --- Tight Auto-Crop Logic via Alpha Thresholding ---
    # Extract alpha channel and ignore faint semi-transparent edge pixels/glow
    alpha_channel = isolated_rgba.getchannel('A')
    # Threshold: only count pixels with alpha > 200 as the true object body
    mask = alpha_channel.point(lambda p: 255 if p > 200 else 0)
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
        
        isolated_rgba = isolated_rgba.crop((new_left, new_top, new_right, new_bottom))
    else:
        print(f"Warning: No object detected in {input_file.name}. Proceeding without crop.")

    final_res = f"{isolated_rgba.width}x{isolated_rgba.height}"
    final_ppi = init_ppi

    # 3. Post-Isolation Grayscale Conversion
    r, g, b, alpha = isolated_rgba.split()
    gray_base = Image.merge("RGB", (r, g, b)).convert("L")
    gray_rgba = Image.merge("RGBA", (gray_base, gray_base, gray_base, alpha))

    # 4. Background & Save Logic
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
    parser = argparse.ArgumentParser(description="Batch isolate subjects, auto-crop, apply grayscale, log resolutions, and set background.")
    parser.add_argument("input_path", help="Path to a single image file OR a directory of images")
    parser.add_argument("--bg", default="white", choices=["white", "black", "transparent"])
    parser.add_argument("-o", "--outdir", default=None)
    parser.add_argument("--pad", type=float, default=5.0, help="Padding percentage around the auto-detected object (default: 5.0)")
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
    
    # --- UPGRADED TO IS-NET ---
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