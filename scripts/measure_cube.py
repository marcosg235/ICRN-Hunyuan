import cv2
import numpy as np
import argparse
import os
from rembg import remove

def main():
    parser = argparse.ArgumentParser(description="Automated object measurement using rembg and estimated Z-height.")
    parser.add_argument("--img", type=str, required=True, help="Path to the captured image")
    parser.add_argument("--k_matrix", type=str, required=True, help="Path to camera_matrix.npy")
    parser.add_argument("--dist_coeff", type=str, required=True, help="Path to dist_coeffs.npy")
    parser.add_argument("--extrinsics", type=str, required=True, help="Path to extrinsics.npz")
    parser.add_argument("--output", type=str, default="measured_auto.jpg", help="Output annotated image")
    parser.add_argument("--estimated_height", type=float, default=0.0, 
                        help="Estimated height of the object in mm to correct perspective projection")
    args = parser.parse_args()

    # 1. Load Matrices
    K = np.load(args.k_matrix)
    dist = np.load(args.dist_coeff)
    ext = np.load(args.extrinsics)
    
    rvec = ext['rvec']
    tvec = ext['tvec']
    R = ext.get('R')
    if R is None:
        R, _ = cv2.Rodrigues(rvec)

    # 2. Build Homography Matrix (Offset to Estimated Z-Plane)
    tvec_offset = tvec + (R[:, 2].reshape(3, 1) * -args.estimated_height)
    H1 = np.column_stack((R[:, 0], R[:, 1], tvec_offset.flatten()))
    H = K @ H1
    H_inv = np.linalg.inv(H)

    # 3. Read and Undistort Image
    img = cv2.imread(args.img)
    if img is None:
        raise FileNotFoundError(f"Could not load image {args.img}")
    
    img_undist = cv2.undistort(img, K, dist, None, K)
    
    # 4. Automated Object Isolation via Paper Masking
    gray = cv2.cvtColor(img_undist, cv2.COLOR_BGR2GRAY)
    blur = cv2.GaussianBlur(gray, (5, 5), 0)
    
    # Step A: Threshold to find the bright white paper
    _, paper_thresh = cv2.threshold(blur, 170, 255, cv2.THRESH_BINARY)
    paper_contours, _ = cv2.findContours(paper_thresh, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    
    if not paper_contours:
        print("Could not detect the white paper background.")
        return
        
    paper_contour = max(paper_contours, key=cv2.contourArea)
    
    # Step B: Create a mask of strictly the paper interior
    paper_mask = np.zeros_like(gray)
    cv2.drawContours(paper_mask, [paper_contour], -1, 255, thickness=cv2.FILLED)
    
    # Erode the mask severely (25 pixels) so the search area stays completely 
    # away from the table edges, shadows, and the physical borders of the paper.
    kernel = np.ones((25, 25), np.uint8)
    paper_mask = cv2.erode(paper_mask, kernel, iterations=1)
    
    # Step C: Find edges ONLY inside the eroded paper mask
    edges = cv2.Canny(blur, 40, 120)
    edges_inside_paper = cv2.bitwise_and(edges, edges, mask=paper_mask)
    
    # Thicken the object edges to form a solid connected shape
    edges_inside_paper = cv2.dilate(edges_inside_paper, np.ones((3, 3), np.uint8), iterations=2)

    # 5. Find the Object Contour
    contours, _ = cv2.findContours(edges_inside_paper, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    
    h, w = img_undist.shape[:2]
    valid_contours = [c for c in contours if 200 < cv2.contourArea(c) < (h * w * 0.10)]
    
    if not valid_contours:
        print("No valid object contours found inside the paper region.")
        cv2.imwrite(args.output.replace(".jpg", "_debug_edges.jpg"), edges_inside_paper)
        return
        
    obj_contour = max(valid_contours, key=cv2.contourArea)

    # 6. Extract 2D Bounding Box
    rect = cv2.minAreaRect(obj_contour)
    box_pts_2d = cv2.boxPoints(rect)
    box_pts_2d = np.int32(box_pts_2d)

    # 7. Project 2D Pixels to 3D World (Z = estimated_height)
    world_pts = []
    for pt in box_pts_2d:
        p2d = np.array([pt[0], pt[1], 1.0])
        p3d = H_inv @ p2d
        X = p3d[0] / p3d[2]
        Y = p3d[1] / p3d[2]
        world_pts.append(np.array([X, Y, args.estimated_height]))

    # 8. Calculate Physical Dimensions
    dist_0_1 = np.linalg.norm(world_pts[0] - world_pts[1])
    dist_1_2 = np.linalg.norm(world_pts[1] - world_pts[2])

    print(f"Extracted Dimensions (Projected to Z={args.estimated_height}mm):")
    print(f"Length: {dist_0_1:.2f} mm")
    print(f"Width:  {dist_1_2:.2f} mm")

    # 9. Annotate Output
    cv2.drawContours(img_undist, [box_pts_2d], 0, (0, 255, 0), 2)
    
    for pt in box_pts_2d:
        cv2.circle(img_undist, tuple(pt), 5, (0, 0, 255), -1)
    
    mid_0_1 = ((box_pts_2d[0][0] + box_pts_2d[1][0]) // 2, (box_pts_2d[0][1] + box_pts_2d[1][1]) // 2)
    mid_1_2 = ((box_pts_2d[1][0] + box_pts_2d[2][0]) // 2, (box_pts_2d[1][1] + box_pts_2d[2][1]) // 2)
    
    cv2.putText(img_undist, f"{dist_0_1:.1f}mm", mid_0_1, cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 255), 2)
    cv2.putText(img_undist, f"{dist_1_2:.1f}mm", mid_1_2, cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 0, 0), 2)

    os.makedirs(os.path.dirname(args.output) if os.path.dirname(args.output) else '.', exist_ok=True)
    cv2.imwrite(args.output, img_undist)
    print(f"Annotated result saved to: {args.output}")

if __name__ == "__main__":
    main()