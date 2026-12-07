"""
Object Isolation and Dimension Extraction Script - Iteration 10
Features:
- Adjustable Difference Thresholding (Exposes the absdiff threshold to the CLI to balance shadow retention vs bed rejection).
- Relaxed Default HSV Bounds (Saturation/Value minimums lowered to retain shadowed vertical walls).
- Hybrid Masking (Difference Mask + HSV Mask).
- Full-Frame Grid Reference & ROC Visualization.
"""

import argparse
from pathlib import Path
import cv2
import numpy as np

def safe_align_and_extract_object(ref_image_path, target_image_path, output_path, grid_output_path, scale_factor, roc, hsv_lower, hsv_upper, diff_thresh, grid_spacing):
    ref_path = Path(ref_image_path)
    target_path = Path(target_image_path)
    out_path = Path(output_path)
    grid_out_path = Path(grid_output_path)

    if not ref_path.exists() or not target_path.exists():
        raise FileNotFoundError("Could not find reference or target images.")

    ref_img = cv2.imread(str(ref_path))
    target_img = cv2.imread(str(target_path))

    ref_gray = cv2.cvtColor(ref_img, cv2.COLOR_BGR2GRAY)
    target_gray = cv2.cvtColor(target_img, cv2.COLOR_BGR2GRAY)

    # 1. Setup ECC Alignment
    h, w = ref_gray.shape
    align_mask = np.ones((h, w), dtype=np.uint8) * 255
    center_x, center_y = w // 2, h // 2
    cv2.rectangle(align_mask, (center_x - 300, center_y - 300), (center_x + 300, center_y + 300), 0, -1)

    warp_matrix = np.eye(2, 3, dtype=np.float32)
    criteria = (cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_COUNT, 50, 1e-3)

    try:
        _, warp_matrix = cv2.findTransformECC(ref_gray, target_gray, warp_matrix, cv2.MOTION_AFFINE, criteria, inputMask=align_mask)
        aligned_target = cv2.warpAffine(target_img, warp_matrix, (w, h), flags=cv2.INTER_LINEAR + cv2.WARP_INVERSE_MAP)
        print("Camera alignment successful.")
    except cv2.error:
        print("Camera alignment skipped; using target image directly.")
        aligned_target = target_img

    xmin, xmax, ymin, ymax = roc

    # 2. Generate Full-Frame Grid Reference Image
    if grid_spacing > 0:
        grid_ref_img = aligned_target.copy()
        
        for x in range(0, w, grid_spacing):
            cv2.line(grid_ref_img, (x, 0), (x, 20), (0, 255, 0), 2)
            cv2.line(grid_ref_img, (x, h), (x, h - 20), (0, 255, 0), 2)
            cv2.putText(grid_ref_img, str(x), (x + 5, 35), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 255, 0), 2)

        for y in range(0, h, grid_spacing):
            cv2.line(grid_ref_img, (0, y), (20, y), (0, 255, 0), 2)
            cv2.line(grid_ref_img, (w, y), (w - 20, y), (0, 255, 0), 2)
            cv2.putText(grid_ref_img, str(y), (25, y + 5), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 255, 0), 2)
            
        if xmax > xmin and ymax > ymin:
            cv2.rectangle(grid_ref_img, (xmin, ymin), (xmax, ymax), (0, 0, 255), 3)
            cv2.putText(grid_ref_img, "Active ROC", (xmin + 10, ymin + 35), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)

        grid_out_path.parent.mkdir(parents=True, exist_ok=True)
        cv2.imwrite(str(grid_out_path), grid_ref_img)
        print(f"Grid reference image saved to {grid_out_path.resolve()}")

    # 3. HYBRID MASKING: Difference Mask + HSV Mask
    # A. Difference Mask (Uses CLI threshold)
    aligned_target_gray = cv2.cvtColor(aligned_target, cv2.COLOR_BGR2GRAY)
    ref_blur = cv2.GaussianBlur(ref_gray, (5, 5), 0)
    target_blur = cv2.GaussianBlur(aligned_target_gray, (5, 5), 0)
    diff = cv2.absdiff(ref_blur, target_blur)
    _, diff_mask = cv2.threshold(diff, diff_thresh, 255, cv2.THRESH_BINARY)

    # B. Dynamic HSV Clamping 
    hsv = cv2.cvtColor(aligned_target, cv2.COLOR_BGR2HSV)
    lower_bound = np.array(hsv_lower)  
    upper_bound = np.array(hsv_upper)
    hsv_mask = cv2.inRange(hsv, lower_bound, upper_bound)

    # C. Intersection (Must be physically different AND the right color)
    mask = cv2.bitwise_and(hsv_mask, diff_mask)

    # 4. Apply ROC (Region of Crop)
    if xmax > xmin and ymax > ymin:
        roc_mask = np.zeros_like(mask)
        cv2.rectangle(roc_mask, (xmin, ymin), (xmax, ymax), 255, -1)
        mask = cv2.bitwise_and(mask, roc_mask)
        print(f"Applied ROC constraint: X({xmin}-{xmax}), Y({ymin}-{ymax})")

    # 5. Morphological Cleanup (Maintains 3x3 to preserve sharp physical corners)
    open_kernel = np.ones((3, 3), np.uint8)
    close_kernel = np.ones((3, 3), np.uint8) 
    mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, open_kernel)
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, close_kernel)

    # 6. Sub-Pixel Contour Refinement via Upscaling
    high_res_h, high_res_w = h * scale_factor, w * scale_factor
    high_res_mask = cv2.resize(mask, (high_res_w, high_res_h), interpolation=cv2.INTER_CUBIC)
    _, high_res_mask = cv2.threshold(high_res_mask, 127, 255, cv2.THRESH_BINARY)

    contours, _ = cv2.findContours(high_res_mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    final_high_res_mask = np.zeros_like(high_res_mask)
    
    if contours:
        largest_contour = max(contours, key=cv2.contourArea)
        if cv2.contourArea(largest_contour) > (200 * (scale_factor ** 2)):
            cv2.drawContours(final_high_res_mask, [largest_contour], 0, 255, thickness=cv2.FILLED)
    else:
        print("Warning: No contours found within the defined ROC and HSV bounds.")

    final_mask = cv2.resize(final_high_res_mask, (w, h), interpolation=cv2.INTER_AREA)
    _, final_mask = cv2.threshold(final_mask, 127, 255, cv2.THRESH_BINARY)

    # 7. Final Export
    isolated_object = cv2.bitwise_and(aligned_target, aligned_target, mask=final_mask)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), isolated_object)
    print(f"Clean extraction saved to {out_path.resolve()}")
            
    return isolated_object, final_mask

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ref", type=str, required=True, help="Path to empty bed image")
    parser.add_argument("--target", type=str, required=True, help="Path to print image")
    parser.add_argument("--output", type=str, default="extracts/object.png", help="Clean extraction output path")
    parser.add_argument("--grid_output", type=str, default="extracts/grid_reference.png", help="Path for the full-frame grid reference image")
    parser.add_argument("--scale", type=int, default=2, help="Upscaling factor")
    
    # ROC / Cropping Boundaries
    parser.add_argument("--xmin", type=int, default=0, help="Left crop boundary")
    parser.add_argument("--xmax", type=int, default=0, help="Right crop boundary")
    parser.add_argument("--ymin", type=int, default=0, help="Top crop boundary")
    parser.add_argument("--ymax", type=int, default=0, help="Bottom crop boundary")
    
    # Target Blue Filament Hues (Relaxed floors to retain shadows)
    parser.add_argument("--lower_hsv", type=int, nargs=3, default=[90, 60, 60], help="Lower HSV bounds (e.g., 90 60 60)")
    parser.add_argument("--upper_hsv", type=int, nargs=3, default=[130, 255, 255], help="Upper HSV bounds (e.g., 130 255 255)")
    
    # Difference Threshold (For tuning out bed reflections)
    parser.add_argument("--diff_thresh", type=int, default=10, help="Minimum grayscale difference to ignore bed reflections (default: 10)")

    # Grid Spacing
    parser.add_argument("--grid", type=int, default=200, help="Pixel spacing for border ticks (0 to disable)")

    args = parser.parse_args()
    
    safe_align_and_extract_object(
        args.ref, 
        args.target, 
        args.output,
        args.grid_output,
        args.scale, 
        roc=(args.xmin, args.xmax, args.ymin, args.ymax),
        hsv_lower=args.lower_hsv,
        hsv_upper=args.upper_hsv,
        diff_thresh=args.diff_thresh,
        grid_spacing=args.grid
    )