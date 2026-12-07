import cv2
import numpy as np
import glob
import os

def calibrate_camera(images_folder="camera_k_calibration/", pattern_size=(8, 5), square_size_mm=25.0):
    # Criteria for sub-pixel corner refinement
    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.001)

    # Prepare 3D object points for the chessboard (e.g., (0,0,0), (25,0,0), (50,0,0) ...)
    objp = np.zeros((pattern_size[0] * pattern_size[1], 3), np.float32)
    objp[:, :2] = np.mgrid[0:pattern_size[0], 0:pattern_size[1]].T.reshape(-1, 2) * square_size_mm

    objpoints = [] # 3D points in real world space
    imgpoints = [] # 2D points in image plane

    images = glob.glob(os.path.join(images_folder, "*.jpg")) + glob.glob(os.path.join(images_folder, "*.png"))
    
    if not images:
        raise ValueError(f"No images found in folder '{images_folder}'. Please provide calibration captures.")

    valid_images_count = 0
    h, w = 0, 0

    for fname in images:
        img = cv2.imread(fname)
        if img is None:
            continue
        h, w = img.shape[:2]
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

        # Find the chessboard corners
        ret, corners = cv2.findChessboardCorners(gray, pattern_size, None)

        if ret:
            objpoints.append(objp)
            corners2 = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)
            imgpoints.append(corners2)
            valid_images_count += 1
            print(f"Successfully extracted corners from: {fname}")
        else:
            print(f"Chessboard not detected in: {fname}")

    if valid_images_count == 0:
        raise ValueError("Calibration failed: Chessboard corners could not be found in any of the provided images.")

    # Perform camera calibration
    ret, mtx, dist, rvecs, tvecs = cv2.calibrateCamera(objpoints, imgpoints, (w, h), None, None)

    # Save camera matrix and distortion coefficients
    np.save("camera_k_calibration/camera_matrix.npy", mtx)
    np.save("camera_k_calibration/dist_coeffs.npy", dist)
    
    print("\n--- Calibration Successful ---")
    print(f"Used {valid_images_count} valid images.")
    print("Saved Camera Matrix to 'camera_matrix.npy'")
    print("Saved Distortion Coefficients to 'dist_coeffs.npy'")
    print("\nIntrinsic Matrix (K):\n", mtx)
    
    return mtx, dist

if __name__ == "__main__":
    calibrate_camera(images_folder="camera_k_calibration/", pattern_size=(8, 5), square_size_mm=25.0)