import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_fine_tuned_base_triangle(image_path, matrix_path, output_path):
    img_path = Path(image_path)
    if not img_path.exists():
        raise FileNotFoundError(f"Could not find image at {img_path.resolve()}")
        
    img = cv2.imread(str(img_path))
    display_img = img.copy()
    
    try:
        H = np.load(matrix_path)
    except FileNotFoundError:
        raise FileNotFoundError(f"Homography matrix missing at {matrix_path}. Run setup_coord_sys.py first.")

    # 1. Color-Based Isolation (HSV) to isolate main filament body and reject bed noise[cite: 3]
    hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV)
    lower_purple = np.array([115, 30, 30])
    upper_purple = np.array([165, 255, 255])
    mask = cv2.inRange(hsv, lower_purple, upper_purple)

    mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, np.ones((7, 7), np.uint8))

    def pixel_to_world(u, v):
        vec = np.array([u, v, 1.0])
        world_vec = np.dot(H, vec)
        return world_vec[0] / world_vec[2], world_vec[1] / world_vec[2]

    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        print("No object detected matching filament color.")
        return
    
    largest_contour = max(contours, key=cv2.contourArea)

    # 2. Tighter polygon approximation to snap cleanly onto true physical corners
    epsilon = 0.001 * cv2.arcLength(largest_contour, True)
    approx = cv2.approxPolyDP(largest_contour, epsilon, True)
    pts = approx.reshape(-1, 2)

    x, y, w, h = cv2.boundingRect(largest_contour)
    base_min_y = y + int(h * 0.88)  # strictly target the absolute bottom footprint zone

    valid_base_pts = []
    for pt in pts:
        x_c, y_c = int(pt[0]), int(pt[1])
        if y_c >= base_min_y and 0 <= y_c < mask.shape[0] and 0 <= x_c < mask.shape[1]:
            if mask[y_c, x_c] > 0:
                valid_base_pts.append((x_c, y_c))

    if len(valid_base_pts) < 3:
        for cnt_pt in largest_contour:
            x_c, y_c = cnt_pt[0][0], cnt_pt[0][1]
            if y_c >= base_min_y and mask[y_c, x_c] > 0:
                valid_base_pts.append((x_c, y_c))

    arr = np.array(valid_base_pts)
    left_pt = tuple(arr[np.argmin(arr[:, 0])])
    right_pt = tuple(arr[np.argmax(arr[:, 0])])
    front_pt = tuple(arr[np.argmax(arr[:, 1])])
    triangle_pts = [left_pt, front_pt, right_pt]

    triangle_segments = [
        (triangle_pts[0], triangle_pts[1]),
        (triangle_pts[1], triangle_pts[2]),
        (triangle_pts[2], triangle_pts[0])
    ]

    for p1, p2 in triangle_segments:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        # Thinned line thickness (1) and smaller corner circles (2) for precision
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
    print(f"Fine-tuned base measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Fine-tuned color-clamped base triangle measurement.")
    parser.add_argument("--image", type=str, default="extracts/object.png", help="Path to input image")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy", help="Path to homography matrix")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png", help="Output path")
    
    args = parser.parse_args()
    measure_fine_tuned_base_triangle(args.image, args.matrix, args.output)