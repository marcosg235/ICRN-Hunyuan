import argparse
from pathlib import Path
import cv2
import numpy as np

def safe_align_and_extract_object(ref_image_path, target_image_path, output_path="extracts/object.png"):
    # Convert to Path objects to handle different directories and path separators securely
    ref_path = Path(ref_image_path)
    target_path = Path(target_image_path)
    out_path = Path(output_path)

    if not ref_path.exists():
        raise FileNotFoundError(f"Could not find reference image at {ref_path.resolve()}")
    if not target_path.exists():
        raise FileNotFoundError(f"Could not find target image at {target_path.resolve()}")

    # cv2.imread supports both JPG and PNG formats automatically
    ref_img = cv2.imread(str(ref_path))
    target_img = cv2.imread(str(target_path))

    if ref_img is None:
        raise ValueError(f"Could not load reference image at {ref_path}. Ensure it is a valid JPG or PNG file.")
    if target_img is None:
        raise ValueError(f"Could not load target image at {target_path}. Ensure it is a valid JPG or PNG file.")

    ref_gray = cv2.cvtColor(ref_img, cv2.COLOR_BGR2GRAY)
    target_gray = cv2.cvtColor(target_img, cv2.COLOR_BGR2GRAY)

    # 1. Create an Alignment Mask (exclude center where print sits)
    h, w = ref_gray.shape
    align_mask = np.ones((h, w), dtype=np.uint8) * 255
    center_x, center_y = w // 2, h // 2
    cv2.rectangle(align_mask, (center_x - 300, center_y - 300), (center_x + 300, center_y + 300), 0, -1)

    # 2. Setup ECC Alignment (Camera bump safety)
    warp_mode = cv2.MOTION_AFFINE
    warp_matrix = np.eye(2, 3, dtype=np.float32)
    criteria = (cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_COUNT, 50, 1e-3)

    try:
        _, warp_matrix = cv2.findTransformECC(ref_gray, target_gray, warp_matrix, warp_mode, criteria, inputMask=align_mask)
        aligned_target = cv2.warpAffine(target_img, warp_matrix, (w, h), 
                                        flags=cv2.INTER_LINEAR + cv2.WARP_INVERSE_MAP)
        print("Camera alignment successful (bump corrected).")
    except cv2.error:
        print("Camera alignment skipped or failed; using target image directly.")
        aligned_target = target_img

    # 3. Color-Based Isolation (HSV) on the aligned target image
    hsv = cv2.cvtColor(aligned_target, cv2.COLOR_BGR2HSV)
    
    # Robust HSV range for purple/magenta print
    lower_purple = np.array([115, 30, 30])
    upper_purple = np.array([165, 255, 255])
    
    mask = cv2.inRange(hsv, lower_purple, upper_purple)
    
    # Morphological cleanup & solid contour filling
    # Increased closing kernel size (11x11) bridges gaps and absorbs nearby bed debris at the base
    open_kernel = np.ones((5, 5), np.uint8)
    close_kernel = np.ones((11, 11), np.uint8)
    
    mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, open_kernel)
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, close_kernel)
    
    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    
    final_mask = np.zeros_like(mask)
    if contours:
        largest_contour = max(contours, key=cv2.contourArea)
        if cv2.contourArea(largest_contour) > 200:
            # Solid fill the main object contour
            cv2.drawContours(final_mask, [largest_contour], 0, 255, thickness=cv2.FILLED)
            
            # Extract precise rotated dimensions using minAreaRect
            rect = cv2.minAreaRect(largest_contour)
            print(f"Object Dimensions (Pixels): Width = {rect[1][0]:.1f}, Height = {rect[1][1]:.1f}")

    # 4. Extract the colored object with a black background
    isolated_object = cv2.bitwise_and(aligned_target, aligned_target, mask=final_mask)
    
    # 5. Save output securely
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), isolated_object)
    print(f"Success! Saved isolated object to {out_path.resolve()}")
            
    return isolated_object, final_mask

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Safely align images and extract a colored object using a reference background.")
    
    parser.add_argument(
        "--ref",
        type=str,
        required=True,
        help="Path to the reference/empty image (e.g., test_images/empty_bed.jpg)"
    )
    parser.add_argument(
        "--target",
        type=str,
        required=True,
        help="Path to the target image containing the print (e.g., test_images/dark1.jpg)"
    )
    parser.add_argument(
        "--output",
        type=str,
        default="extracts/object.png",
        help="Path to save the resulting isolated object image (default: extracts/object.png)"
    )

    args = parser.parse_args()

    safe_align_and_extract_object(
        ref_image_path=args.ref,
        target_image_path=args.target,
        output_path=args.output
    )