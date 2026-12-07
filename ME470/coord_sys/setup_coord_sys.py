import argparse
from pathlib import Path
import cv2
import numpy as np
import os

def calibrate_and_generate_homography(image_path, pattern_size=(8, 5), square_size_mm=25.0, mtx_path="camera_k_calibration/camera_matrix.npy", dist_path="camera_k_calibration/dist_coeffs.npy"):
    # Convert to a Path object to handle different directories and path separators securely[cite: 1]
    img_path = Path(image_path)
    
    if not img_path.exists():
        raise FileNotFoundError(f"Could not find image at {img_path.resolve()}")
        
    # cv2.imread supports both JPG and PNG formats automatically[cite: 1]
    img = cv2.imread(str(img_path))
    if img is None:
        raise ValueError(f"Could not load image at {img_path}. Ensure it is a valid JPG or PNG file.")
        
    # --- APPLIED CAMERA UNDISTORTION ---
    if os.path.exists(mtx_path) and os.path.exists(dist_path):
        mtx = np.load(mtx_path)
        dist = np.load(dist_path)
        img = cv2.undistort(img, mtx, dist, None, mtx)
        print("Successfully applied camera undistortion prior to corner detection.")
    else:
        print("Warning: Intrinsic calibration files not found. Proceeding with raw distorted image.")
        
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    
    # 1. Find chessboard inner corners[cite: 1]
    ret, corners = cv2.findChessboardCorners(gray, pattern_size, None)
    if not ret:
        raise ValueError("Chessboard corners not detected. Check lighting or focus.")
        
    # Refine corner locations to sub-pixel accuracy[cite: 1]
    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.001)
    corners_subpix = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)
    
    # 2. Define real-world coordinates with flipped X-axis and relocated origin[cite: 1]
    max_x = (pattern_size[0] - 1) * square_size_mm
    
    grid_x, grid_y = np.mgrid[0:pattern_size[0], 0:pattern_size[1]]
    
    # Flip X coordinates so 0 starts at the opposite corner[cite: 1]
    x_coords = max_x - (grid_x.T.reshape(-1) * square_size_mm)
    y_coords = grid_y.T.reshape(-1) * square_size_mm
    
    objp = np.zeros((pattern_size[0] * pattern_size[1], 3), np.float32)
    objp[:, 0] = x_coords
    objp[:, 1] = y_coords
    
    src_world_points = objp[:, :2].reshape(-1, 1, 2)
    dst_pixel_points = corners_subpix.reshape(-1, 1, 2)
    
    # 3. Compute and save the new Homography Matrix with tightened RANSAC[cite: 1]
    H_matrix, status = cv2.findHomography(dst_pixel_points, src_world_points, cv2.RANSAC, 2.0)
    
    os.makedirs("calibration", exist_ok=True)
    np.save("calibration/homography_matrix.npy", H_matrix)
    print("Flipped coordinate homography matrix successfully computed and saved.")
    return H_matrix, corners_subpix, objp

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Generate a flipped coordinate homography matrix from a calibration image.")
    
    parser.add_argument("--image", type=str, required=True, help="Path to the input JPG or PNG calibration image")
    parser.add_argument("--squaresize", type=float, default=25.0, help="Square size in mm (default: 25.0)")
    parser.add_argument("--cols", type=int, default=8, help="Chessboard pattern inner columns (default: 8)")
    parser.add_argument("--rows", type=int, default=5, help="Chessboard pattern inner rows (default: 5)")
    parser.add_argument("--cam_matrix", type=str, default="camera_k_calibration/camera_matrix.npy", help="Path to camera matrix")
    parser.add_argument("--dist_coeffs", type=str, default="camera_k_calibration/dist_coeffs.npy", help="Path to distortion coefficients")

    args = parser.parse_args()

    calibrate_and_generate_homography(
        image_path=args.image, 
        pattern_size=(args.cols, args.rows), 
        square_size_mm=args.squaresize,
        mtx_path=args.cam_matrix,
        dist_path=args.dist_coeffs
    )