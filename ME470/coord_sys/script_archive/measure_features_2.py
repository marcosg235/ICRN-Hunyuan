import argparse
from pathlib import Path
import cv2
import numpy as np

def measure_base_features(image_path, matrix_path, output_path):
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
    _, thresh = cv2.threshold(gray, 10, 255, cv2.THRESH_BINARY)
    
    contours, _ = cv2.findContours(thresh, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        print("No object detected in the image.")
        return

    largest_contour = max(contours, key=cv2.contourArea)

    # Fit a gentle polygon approximation to get clean vertices along the outline
    epsilon = 0.003 * cv2.arcLength(largest_contour, True)
    approx = cv2.approxPolyDP(largest_contour, epsilon, True)
    pts = approx.reshape(-1, 2)

    def pixel_to_world(u, v):
        vec = np.array([u, v, 1.0])
        world_vec = np.dot(H, vec)
        return world_vec[0] / world_vec[2], world_vec[1] / world_vec[2]

    # Target the lowest portion of the object where the base sits
    y_coords = pts[:, 1]
    max_y = np.max(y_coords)
    min_y = np.min(y_coords)
    height_range = max_y - min_y
    
    # Consider only segments in the bottom 35% of the object
    lower_threshold = max_y - (height_range * 0.35)

    segments = []
    for i in range(len(pts)):
        p1 = pts[i]
        p2 = pts[(i + 1) % len(pts)]
        
        # Check if both points are in the lower base zone
        if p1[1] >= lower_threshold and p2[1] >= lower_threshold:
            pix_dist = np.linalg.norm(p1 - p2)
            if pix_dist > 8:  # filter tiny artifacts
                segments.append({'p1': p1, 'p2': p2, 'pix_dist': pix_dist})

    # Sort by pixel length and take the top 2 distinct base edges
    segments = sorted(segments, key=lambda x: x['pix_dist'], reverse=True)
    
    # Filter out overlapping or duplicate segments to get two unique orthogonal edges
    unique_segments = []
    for seg in segments:
        if len(unique_segments) >= 2:
            break
        # Ensure it doesn't duplicate a very close segment
        too_close = False
        for existing in unique_segments:
            d1 = np.linalg.norm(seg['p1'] - existing['p1'])
            d2 = np.linalg.norm(seg['p2'] - existing['p2'])
            if d1 < 10 or d2 < 10:
                too_close = True
                break
        if not too_close:
            unique_segments.append(seg)

    # Fallback if specific filtered segments aren't met
    if not unique_segments and len(segments) > 0:
        unique_segments = segments[:2]

    for seg in unique_segments:
        p1, p2 = seg['p1'], seg['p2']
        
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        # Draw precise feature lines and corner points
        cv2.line(display_img, tuple(p1), tuple(p2), (0, 255, 0), 1)
        cv2.circle(display_img, tuple(p1), 2, (0, 255, 0), -1)
        cv2.circle(display_img, tuple(p2), 2, (0, 255, 0), -1)
        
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
    print(f"Feature measurement output saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Measure physical base features using filtered contour vertices.")
    parser.add_argument("--image", type=str, default="object.png", help="Path to isolated object image")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy", help="Path to homography matrix .npy file")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png", help="Output path for the dimensioned image")
    
    args = parser.parse_args()
    measure_base_features(args.image, args.matrix, args.output)