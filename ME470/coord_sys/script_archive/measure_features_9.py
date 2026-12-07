"""
Feature Measurement Script - Iteration 12
Features:
- Raw-Contour Anchoring (Guarantees points are physically on the rasterized object edge)
- Outward Normal Vector Offsets (Pulls labels away from the object using normal vectors)
- Leader Lines (Connects offset labels cleanly back to the measurement segment)
"""

import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_polished_base_triangle(image_path, matrix_path, output_path):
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

    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        print("No object detected.")
        return
    
    largest_contour = max(contours, key=cv2.contourArea)
    _, _, w, _ = cv2.boundingRect(largest_contour)
    
    # Extract the raw, un-approximated physical boundary points
    raw_pts = largest_contour.reshape(-1, 2)
    
    # Calculate simplified polygon strictly for structural routing
    epsilon = 0.01 * cv2.arcLength(largest_contour, True)
    approx = cv2.approxPolyDP(largest_contour, epsilon, True)
    approx_pts = approx.reshape(-1, 2)

    # 1. FIND FRONT TIP: The absolute lowest physical pixel in the raw mask (Max Y)
    front_pt = tuple(raw_pts[np.argmax(raw_pts[:, 1])])

    # Find the nearest approx point to use as a starting index for our perimeter walk
    approx_front_idx = np.argmin(np.sum((approx_pts - front_pt)**2, axis=1))
    min_dist = w * 0.03  # Minimum travel distance to clear micro-chamfers

    candidate1 = None
    candidate2 = None

    # Walk backward along the approx perimeter
    for i in range(1, len(approx_pts)):
        pt = approx_pts[(approx_front_idx - i) % len(approx_pts)]
        if np.linalg.norm(pt - front_pt) > min_dist:
            candidate1 = pt
            break
            
    # Walk forward along the approx perimeter
    for i in range(1, len(approx_pts)):
        pt = approx_pts[(approx_front_idx + i) % len(approx_pts)]
        if np.linalg.norm(pt - front_pt) > min_dist:
            candidate2 = pt
            break

    # Sort structural candidates by left/right orientation
    if candidate1[0] < candidate2[0]:
        left_approx, right_approx = candidate1, candidate2
    else:
        left_approx, right_approx = candidate2, candidate1

    # 2. RAW-CONTOUR ANCHORING: Forcibly snap the structural points to the nearest true edge pixel
    def snap_to_raw(pt, raw_array):
        distances = np.sum((raw_array - pt)**2, axis=1)
        return tuple(raw_array[np.argmin(distances)])

    left_pt = snap_to_raw(left_approx, raw_pts)
    right_pt = snap_to_raw(right_approx, raw_pts)
    # front_pt is already pulled natively from raw_pts

    # 3. DRAW AND MEASURE
    triangle_pts = [left_pt, front_pt, right_pt]
    triangle_segments = [(left_pt, front_pt), (front_pt, right_pt), (right_pt, left_pt)]
    
    # Calculate geometric center of the footprint to orient the labels outward
    cx = sum(p[0] for p in triangle_pts) / 3
    cy = sum(p[1] for p in triangle_pts) / 3

    for p1, p2 in triangle_segments:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        cv2.line(display_img, p1, p2, (0, 255, 0), 1)
        cv2.circle(display_img, p1, 2, (0, 255, 0), -1)
        cv2.circle(display_img, p2, 2, (0, 255, 0), -1)
        
        # Calculate Segment Midpoint
        mid_x = (p1[0] + p2[0]) / 2
        mid_y = (p1[1] + p2[1]) / 2
        
        # Calculate Outward Normal Vector for Label Offset
        dx = p2[0] - p1[0]
        dy = p2[1] - p1[1]
        length = np.hypot(dx, dy)
        
        if length > 0:
            nx, ny = -dy / length, dx / length  # Perpendicular normal
            
            # If the normal points inward toward the center of mass, flip it
            if (mid_x - cx) * nx + (mid_y - cy) * ny < 0:
                nx, ny = -nx, -ny
                
            # Offset distance (push text 40 pixels away from the object edge)
            offset_dist = 40
            label_x = int(mid_x + nx * offset_dist)
            label_y = int(mid_y + ny * offset_dist)
            
            # Draw a faint leader line from the midpoint to the floating label
            cv2.line(display_img, (int(mid_x), int(mid_y)), (label_x, label_y), (0, 200, 0), 1)

            text = f"{mm_dist:.2f} mm"
            font_scale = 0.35
            thickness = 1
            (tw, th), _ = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, font_scale, thickness)
            
            # Center the bounding box precisely at the end of the normal vector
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
    print(f"Polished measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Iteration 12: Raw contour snapping and offset leader lines.")
    parser.add_argument("--image", type=str, default="extracts/object.png")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png")
    args = parser.parse_args()
    measure_polished_base_triangle(args.image, args.matrix, args.output)