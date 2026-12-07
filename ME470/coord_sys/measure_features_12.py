"""
Feature Measurement Script - Iteration 20
Features:
- Z=0 Base Corner Detection (Locks the measurement specifically to the physical print bed plane)
- Macroscopic Lookahead (Ignores microscopic layer-line jaggedness to reach the true corners)
- Absolute Tip Targeting (Locks the front point to the true bottom pixel)
"""

import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_trajectory_corners(image_path, matrix_path, output_path):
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
    
    # 1. FRONT CORNER: Absolute lowest pixel in the unified contour
    max_y = np.max(raw_pts[:, 1])
    front_candidates = raw_pts[raw_pts[:, 1] == max_y]
    
    # If the tip is flat, pick the geometric center of the flat tip
    front_candidates = front_candidates[np.argsort(front_candidates[:, 0])]
    front_pt = tuple(front_candidates[len(front_candidates) // 2])
    
    # Find the exact index of this point in the closed contour loop
    front_idx = np.where((raw_pts == front_pt).all(axis=1))[0][0]

    # 2. PATH EXTRACTION: Unroll the contour into two opposing paths
    path_plus = [raw_pts[(front_idx + i) % N] for i in range(N // 4)]
    path_minus = [raw_pts[(front_idx - i) % N] for i in range(N // 4)]

    # Determine which path is the left side and which is the right side
    if path_plus[5][0] > path_minus[5][0]:
        right_path = path_plus
        left_path = path_minus
    else:
        right_path = path_minus
        left_path = path_plus

    # 3. Z=0 BASE CORNER DETECTION (With Macroscopic Lookahead)
    def find_base_corner(path, is_left, lookahead=15):
        # Walk from the bottom tip. We use a large 'lookahead' step to ignore 
        # local pixel jaggedness/layer lines along the 3D print's edge.
        for i in range(0, len(path) - lookahead):
            curr_x = path[i][0]
            future_x = path[i + lookahead][0]
            
            if is_left:
                # Left side: X should be decreasing. If looking 15 pixels ahead shows 
                # we have stopped expanding leftward, we've hit the vertical wall.
                if future_x >= curr_x - 1:  # -1 allows for a slight vertical/noise wobble
                    return tuple(path[i])
            else:
                # Right side: X should be increasing.
                if future_x <= curr_x + 1:
                    return tuple(path[i])
                    
        # Fallback to the absolute extreme X in the path segment if not cleanly caught
        if is_left:
            return tuple(min(path, key=lambda p: p[0]))
        else:
            return tuple(max(path, key=lambda p: p[0]))

    left_pt = find_base_corner(left_path, is_left=True)
    right_pt = find_base_corner(right_path, is_left=False)

    # 4. DRAW AND MEASURE
    triangle_pts = [left_pt, front_pt, right_pt]
    triangle_segments = [(left_pt, front_pt), (front_pt, right_pt), (right_pt, left_pt)]
    
    # Center of mass for outward label orientation
    cx = sum(p[0] for p in triangle_pts) / 3
    cy = sum(p[1] for p in triangle_pts) / 3

    for p1, p2 in triangle_segments:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        cv2.line(display_img, p1, p2, (0, 255, 0), 1)
        cv2.circle(display_img, p1, 3, (0, 255, 0), -1)
        cv2.circle(display_img, p2, 3, (0, 255, 0), -1)
        
        mid_x = (p1[0] + p2[0]) / 2
        mid_y = (p1[1] + p2[1]) / 2
        
        # Outward Normal Vector logic
        dx_line = p2[0] - p1[0]
        dy_line = p2[1] - p1[1]
        length = np.hypot(dx_line, dy_line)
        
        if length > 0:
            nx, ny = -dy_line / length, dx_line / length
            
            # Flip normal if it points inward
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
    print(f"Z=0 plane measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Iteration 20: Macroscopic Z=0 Corner Detection.")
    parser.add_argument("--image", type=str, default="extracts/object.png")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png")
    args = parser.parse_args()
    measure_trajectory_corners(args.image, args.matrix, args.output)