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
    
    # Load the homography matrix generated from calibration
    try:
        H = np.load(matrix_path)
    except FileNotFoundError:
        raise FileNotFoundError(f"Homography matrix missing at {matrix_path}. Run setup_coord_sys.py first.")

    # Create binary mask from the isolated object (non-black pixels)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    _, thresh = cv2.threshold(gray, 10, 255, cv2.THRESH_BINARY)
    
    # Extract the external contour
    contours, _ = cv2.findContours(thresh, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        print("No object detected in the image.")
        return

    largest_contour = max(contours, key=cv2.contourArea)
    
    # Approximate contour to a polygon to isolate straight continuous edges
    epsilon = 0.015 * cv2.arcLength(largest_contour, True)
    approx = cv2.approxPolyDP(largest_contour, epsilon, True)
    pts = approx.reshape(-1, 2)

    # Function to convert image pixels to real-world coordinates (mm) on the Z=0 plane
    def pixel_to_world(u, v):
        vec = np.array([u, v, 1.0])
        world_vec = np.dot(H, vec)
        return world_vec[0] / world_vec[2], world_vec[1] / world_vec[2]

    # Target the two longest continuous features touching the plate
    # We restrict the search to the bottom 30% of the object's height
    x, y, w, h = cv2.boundingRect(largest_contour)
    bottom_threshold = y + (h * 0.70) 
    
    segments = []
    for i in range(len(pts)):
        pt1 = pts[i]
        pt2 = pts[(i + 1) % len(pts)]
        
        # Validate that both endpoints are low enough to be resting on the bed
        if pt1[1] > bottom_threshold and pt2[1] > bottom_threshold:
            pixel_dist = np.linalg.norm(np.array(pt1) - np.array(pt2))
            segments.append({'pt1': pt1, 'pt2': pt2, 'pix_dist': pixel_dist})

    # Sort segments by pixel length and extract the top 2 structural bases
    segments = sorted(segments, key=lambda x: x['pix_dist'], reverse=True)[:2]

    if not segments:
        print("No planar base edges found. Ensure the object is clearly touching the plate.")
        return

    # Draw lime edge ticks, measurement lines, and metric labels
    for seg in segments:
        p1, p2 = seg['pt1'], seg['pt2']
        
        # Convert pixel points to real-world mm
        w_x1, w_y1 = pixel_to_world(p1[0], p1[1])
        w_x2, w_y2 = pixel_to_world(p2[0], p2[1])
        mm_dist = np.sqrt((w_x2 - w_x1)**2 + (w_y2 - w_y1)**2)
        
        # Render visual line
        cv2.line(display_img, tuple(p1), tuple(p2), (0, 255, 0), 2)
        
        # Render precise corner ticks
        cv2.circle(display_img, tuple(p1), 5, (0, 255, 0), -1)
        cv2.circle(display_img, tuple(p2), 5, (0, 255, 0), -1)
        
        # Format label and calculate text placement
        mid_pt = ((p1[0] + p2[0]) // 2, (p1[1] + p2[1]) // 2 + 25)
        text = f"{mm_dist:.2f} mm"
        
        font_scale = 0.6
        thickness = 2
        (tw, th), _ = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, font_scale, thickness)
        
        # Draw dark background box for label legibility
        cv2.rectangle(display_img, (mid_pt[0]-5, mid_pt[1]-th-5), (mid_pt[0]+tw+5, mid_pt[1]+5), (0,0,0), -1)
        cv2.putText(display_img, text, mid_pt, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 255, 0), thickness, cv2.LINE_AA)

    out_path = Path(output_path)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(out_path), display_img)
    print(f"Dimension labels applied successfully. Output saved to {out_path.resolve()}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Label real-world base dimensions on isolated prints.")
    parser.add_argument("--image", type=str, default="object.png", help="Path to isolated object image")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy", help="Path to homography matrix .npy file")
    parser.add_argument("--output", type=str, default="extracts/labeled_object.png", help="Output path for the dimensioned image")
    
    args = parser.parse_args()
    measure_base_features(args.image, args.matrix, args.output)