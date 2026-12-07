import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_refined_architectural_edges(image_path, matrix_path, output_path):
    img_path = Path(image_path)
    if not img_path.exists():
        raise FileNotFoundError(f"Image not found at {img_path.resolve()}")
        
    img = cv2.imread(str(img_path))
    display_img = img.copy()
    
    try:
        H = np.load(matrix_path)
    except FileNotFoundError:
        raise FileNotFoundError(f"Homography matrix missing at {matrix_path}. Run setup_coord_sys.py first.")

    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    _, mask = cv2.threshold(gray, 10, 255, cv2.THRESH_BINARY)

    def pixel_to_world(u, v):
        vec = np.array([u, v, 1.0])
        world_vec = np.dot(H, vec)
        return world_vec[0] / world_vec[2], world_vec[1] / world_vec[2]

    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        print("No object detected in the image.")
        return
    
    largest_contour = max(contours, key=cv2.contourArea)
    x, y, w, h = cv2.boundingRect(largest_contour)
    third = h / 3.0
    
    zones = {
        'Bottom': (y + 2 * third, y + h),
        'Middle': (y + third, y + 2 * third),
        'Top': (y, y + third)
    }

    # Extract fine polygon approximation to capture sharp architectural tiers
    epsilon = 0.002 * cv2.arcLength(largest_contour, True)
    approx = cv2.approxPolyDP(largest_contour, epsilon, True)
    pts = approx.reshape(-1, 2)

    selected_segments = []

    for zone_name, (z_min, z_max) in zones.items():
        zone_candidates = []
        for i in range(len(pts)):
            p1 = tuple(pts[i])
            p2 = tuple(pts[(i + 1) % len(pts)])
            mid_y = (p1[1] + p2[1]) / 2.0
            
            if z_min <= mid_y <= z_max:
                length = np.linalg.norm(np.array(p1) - np.array(p2))
                if length > 12:  # filter short noise segments
                    zone_candidates.append((p1, p2, length))
        
        if zone_candidates:
            # Pick the longest prominent physical edge in this zone
            best = max(zone_candidates, key=lambda s: s[2])
            selected_segments.append(best[:2])

    # Fallback if any zone is missing an edge
    if len(selected_segments) < 3:
        all_segs = []
        for i in range(len(pts)):
            p1, p2 = tuple(pts[i]), tuple(pts[(i + 1) % len(pts)])
            d = np.linalg.norm(np.array(p1) - np.array(p2))
            if d > 15:
                all_segs.append((p1, p2, d))
        all_segs = sorted(all_segs, key=lambda s: s[2], reverse=True)
        for seg in all_segs:
            if len(selected_segments) >= 3:
                break
            if seg[:2] not in selected_segments:
                selected_segments.append(seg[:2])

    for p1, p2 in selected_segments[:3]:
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        cv2.line(display_img, p1, p2, (0, 255, 0), 1)
        cv2.circle(display_img, p1, 3, (0, 255, 0), -1)
        cv2.circle(display_img, p2, 3, (0, 255, 0), -1)
        
        mid_pt = ((p1[0] + p2[0]) // 2, (p1[1] + p2[1]) // 2 + 15)
        text = f"{mm_dist:.2f} mm"
        
        font_scale = 0.4
        thickness = 1
        (tw, th), _ = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, font_scale, thickness)
        
        cv2.rectangle(display_img, (mid_pt[0]-3, mid_pt[1]-th-3), (mid_pt[0]+tw+3, mid_pt[1]+3), (0,0,0), -1)
        cv2.putText(display_img, text, mid_pt, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 255, 0), thickness, cv2.LINE_AA)

    out_path = Path(output_path)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), display_img)
    print(f"Refined architectural edge measurement saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Measure refined architectural edges using polygon contour zoning.")
    parser.add_argument("--image", type=str, default="extracts/object.png", help="Path to isolated object image")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy", help="Path to homography matrix .npy file")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png", help="Output path for the dimensioned image")
    
    args = parser.parse_args()
    measure_refined_architectural_edges(args.image, args.matrix, args.output)