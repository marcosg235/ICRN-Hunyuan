"""
Feature Measurement Script - Iteration 16
Features:
- Solid Body Buffer (Ensures the absolute bottom point is wrapped by object pixels)
- Z-Axis Verticality Detection (Monitors path angle to stop instantly at structural walls)
- Raw-Contour Anchoring & Outward Label Offsets
"""

import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_z_axis_aware_triangle(image_path, matrix_path, output_path):
    img_path = Path(image_path)
    if not img_path.exists():
        raise FileNotFoundError(f"Could not find image at {img_path.resolve()}")
        
    img = cv2.imread(str(img_path))
    display_img = img.copy()
    
    try:
        H = np.load(matrix_path)
    except FileNotFoundError:
        raise FileNotFoundError(f"Homography matrix missing at {matrix_path}")

    # Create mask directly from the cleanly extracted object
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    _, mask = cv2.threshold(gray, 5, 255, cv2.THRESH_BINARY)
    h_img, w_img = mask.shape

    def pixel_to_world(u, v):
        vec = np.array([u, v, 1.0])
        world_vec = np.dot(H, vec)
        return world_vec[0] / world_vec[2], world_vec[1] / world_vec[2]

    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    if not contours:
        print("No object detected.")
        return
    
    largest_contour = max(contours, key=cv2.contourArea)
    raw_pts = largest_contour.reshape(-1, 2)
    N = len(raw_pts)
    
    # 1. FRONT CORNER WITH SOLID BODY BUFFER
    # Sort all points from bottom to top (highest Y to lowest Y)
    sorted_pts = sorted(raw_pts, key=lambda p: p[1], reverse=True)
    front_pt = tuple(sorted_pts[0])  # Fallback
    front_idx = 0
    
    for pt in sorted_pts:
        x, y = pt[0], pt[1]
        # Buffer Check: Ensure the pixel has neighbors to the left, right, and directly above it.
        # This completely ignores 1-pixel artifacts and forces the point into the solid body.
        if y > 0 and x > 0 and x < w_img - 1:
            if mask[y, x-1] > 0 and mask[y, x+1] > 0 and mask[y-1, x] > 0:
                front_pt = (x, y)
                # Locate this exact valid point in the original contour sequence
                front_idx = np.where((raw_pts == (x, y)).all(axis=1))[0][0]
                break

    # Determine which way the array is ordered
    test_step = min(15, N // 10)
    idx_plus = (front_idx + test_step) % N
    idx_minus = (front_idx - test_step) % N
    
    if raw_pts[idx_plus][0] < raw_pts[idx_minus][0]:
        dir_left = 1
        dir_right = -1
    else:
        dir_left = -1
        dir_right = 1

    # 2. Z-AXIS DETECTION FUNCTION
    def track_z_axis_wall(start_idx, direction):
        corner_idx = start_idx
        step = 5  # Look back 5 pixels to calculate a smooth local angle
        
        for i in range(step, N // 2):
            curr_idx = (start_idx + i * direction) % N
            prev_idx = (start_idx + (i - step) * direction) % N
            
            curr_pt = raw_pts[curr_idx]
            prev_pt = raw_pts[prev_idx]
            
            # Calculate the local movement vector
            dx = abs(curr_pt[0] - prev_pt[0])
            dy = prev_pt[1] - curr_pt[1]  # Positive if moving UP the image
            
            # Z-AXIS TRIGGER: If moving UP, and the angle is extremely vertical 
            # (dy is more than 2.5 times dx, representing an angle steeper than 68 degrees)
            if dy > 0 and dy > 2.5 * max(dx, 1):
                # We have hit the vertical Z-axis wall. The corner is exactly where the inflection began.
                corner_idx = prev_idx
                break
                
        return tuple(raw_pts[corner_idx])

    # 3. TRACE LEFT AND RIGHT CORNERS
    left_pt = track_z_axis_wall(front_idx, dir_left)
    right_pt = track_z_axis_wall(front_idx, dir_right)

    # 4. DRAW AND MEASURE
    triangle_pts = [left_pt, front_pt, right_pt]
    triangle_segments = [(left_pt, front_pt), (front_pt, right_pt), (right_pt, left_pt)]
    
    # Calculate geometric center for label offsets
    cx = sum(p[0] for p in triangle_pts) / 3
    cy = sum(p[1] for p in triangle_pts) / 3

    for p1, p2 in triangle_segments:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        # Segment and physical corners
        cv2.line(display_img, p1, p2, (0, 255, 0), 1)
        cv2.circle(display_img, p1, 3, (0, 255, 0), -1)
        cv2.circle(display_img, p2, 3, (0, 255, 0), -1)
        
        mid_x = (p1[0] + p2[0]) / 2
        mid_y = (p1[1] + p2[1]) / 2
        
        # Normal vector logic
        dx_line = p2[0] - p1[0]
        dy_line = p2[1] - p1[1]
        length = np.hypot(dx_line, dy_line)
        
        if length > 0:
            nx, ny = -dy_line / length, dx_line / length
            
            if (mid_x - cx) * nx + (mid_y - cy) * ny < 0:
                nx, ny = -nx, -ny
                
            offset_dist = 45 
            label_x = int(mid_x + nx * offset_dist)
            label_y = int(mid_y + ny * offset_dist)
            
            cv2.line(display_img, (int(mid_x), int(mid_y)), (label_x, label_y), (0, 200, 0), 1)

            text = f"{mm_dist:.2f} mm"
            font_scale = 0.35
            thickness = 1
            (tw, th), _ = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, font_scale, thickness)
            
            cv2.rectangle(display_img, 
                          (label_x - tw//2 - 2, label_y - th//2 - 2), 
                          (label_x + tw//2 + 2, label_y + th//2 + 2), 
                          (0, 0, 0), -1)
                          
            cv2.putText(display_img, text, 
                        (label_x - tw//2, label_y + th//2), 
                        cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 255, 0), thickness, cv2.LINE_AA)

    out_path = Path(output_path)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), display_img)
    print(f"Z-axis aware measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Iteration 16: Solid body buffer & Z-axis verticality detection.")
    parser.add_argument("--image", type=str, default="extracts/object.png")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png")
    args = parser.parse_args()
    measure_z_axis_aware_triangle(args.image, args.matrix, args.output)