import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_geometric_base_triangle(image_path, matrix_path, output_path):
    img_path = Path(image_path)
    if not img_path.exists():
        raise FileNotFoundError(f"Could not find image at {img_path.resolve()}")
        
    img = cv2.imread(str(img_path))
    display_img = img.copy()
    
    try:
        H = np.load(matrix_path)
    except FileNotFoundError:
        raise FileNotFoundError(f"Homography matrix missing at {matrix_path}")

    # Create mask directly from the pre-isolated object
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
    x, y, w, h = cv2.boundingRect(largest_contour)
    
    # Isolate the bottom 15% of the object to find structural base lines
    base_min_y = y + int(h * 0.85)  
    valid_base_pts = [pt[0] for pt in largest_contour if pt[0][1] >= base_min_y]
    arr = np.array(valid_base_pts)

    # Identify preliminary split point (the front-most/lowest visual corner)
    front_approx_idx = np.argmax(arr[:, 1])
    front_x = arr[front_approx_idx][0]

    # Split base points into Left Edge and Right Edge
    left_half = arr[arr[:, 0] < front_x]
    right_half = arr[arr[:, 0] > front_x]

    # GEOMETRIC ENFORCEMENT: Fit mathematical lines to structural edges
    def get_line_params(line):
        vx, vy, x0, y0 = line[0][0], line[1][0], line[2][0], line[3][0]
        return vy, -vx, vx * y0 - vy * x0

    if len(left_half) > 5 and len(right_half) > 5:
        line_L = cv2.fitLine(left_half, cv2.DIST_L2, 0, 0.01, 0.01)
        line_R = cv2.fitLine(right_half, cv2.DIST_L2, 0, 0.01, 0.01)

        A1, B1, C1 = get_line_params(line_L)
        A2, B2, C2 = get_line_params(line_R)

        # 1. Mathematical Front Point (Intersection of Left and Right lines)
        try:
            front_intersect = np.linalg.solve([[A1, B1], [A2, B2]], [-C1, -C2])
            front_pt = (int(front_intersect[0]), int(front_intersect[1]))
        except np.linalg.LinAlgError:
            front_pt = tuple(arr[front_approx_idx])

        # 2. Mathematical Left Point (Min X intersected with Left Line)
        min_x = int(np.min(arr[:, 0]))
        left_y = int((-C1 - A1 * min_x) / B1) if abs(B1) > 1e-5 else int(arr[np.argmin(arr[:, 0])][1])
        left_pt = (min_x, left_y)

        # 3. Mathematical Right Point (Max X intersected with Right Line)
        max_x = int(np.max(arr[:, 0]))
        right_y = int((-C2 - A2 * max_x) / B2) if abs(B2) > 1e-5 else int(arr[np.argmax(arr[:, 0])][1])
        right_pt = (max_x, right_y)

    else:
        # Fallback if object is too small for line fitting
        left_pt = tuple(arr[np.argmin(arr[:, 0])])
        right_pt = tuple(arr[np.argmax(arr[:, 0])])
        front_pt = tuple(arr[np.argmax(arr[:, 1])])

    triangle_segments = [(left_pt, front_pt), (front_pt, right_pt), (right_pt, left_pt)]

    for p1, p2 in triangle_segments:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        cv2.line(display_img, p1, p2, (0, 255, 0), 1)
        cv2.circle(display_img, p1, 2, (0, 255, 0), -1)
        cv2.circle(display_img, p2, 2, (0, 255, 0), -1)
        
        mid_pt = ((p1[0] + p2[0]) // 2, (p1[1] + p2[1]) // 2 + 12)
        text = f"{mm_dist:.2f} mm"
        
        font_scale = 0.35
        thickness = 1
        (tw, th), _ = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, font_scale, thickness)
        
        cv2.rectangle(display_img, (mid_pt[0]-2, mid_pt[1]-th-2), (mid_pt[0]+tw+2, mid_pt[1]+2), (0,0,0), -1)
        cv2.putText(display_img, text, mid_pt, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 255, 0), thickness, cv2.LINE_AA)

    out_path = Path(output_path)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), display_img)
    print(f"Geometric measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--image", type=str, default="extracts/object.png")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png")
    args = parser.parse_args()
    measure_geometric_base_triangle(args.image, args.matrix, args.output)