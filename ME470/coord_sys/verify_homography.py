import argparse
import cv2
import numpy as np
import os

def verify_homography(image_path, matrix_path, output_path, mtx_path="camera_k_calibration/camera_matrix.npy", dist_path="camera_k_calibration/dist_coeffs.npy"):
    # Load image and saved homography matrix
    img = cv2.imread(image_path)
    if img is None:
        raise FileNotFoundError(f"Image not found at {image_path}. Check path.")

    # --- APPLIED CAMERA UNDISTORTION ---
    if os.path.exists(mtx_path) and os.path.exists(dist_path):
        mtx = np.load(mtx_path)
        dist = np.load(dist_path)
        img = cv2.undistort(img, mtx, dist, None, mtx)
        print("Successfully applied camera undistortion prior to overlay.")
    else:
        print("Warning: Intrinsic calibration files not found. Overlaying on distorted image.")

    H = np.load(matrix_path)
    H_inv = np.linalg.inv(H)

    # Define full inner corner limits (8x5 inner corners with 25mm squares -> 175mm x 100mm)[cite: 2]
    max_x = 7 * 25.0
    max_y = 4 * 25.0

    # 1. Define full-plane bounding box in world coordinates (mm)[cite: 2]
    world_box = np.array([
        [[0.0, 0.0]],
        [[max_x, 0.0]],
        [[max_x, max_y]],
        [[0.0, max_y]]
    ], dtype=np.float32)

    # Map world coordinates back to pixel coordinates using inverse homography[cite: 2]
    pixel_box = cv2.perspectiveTransform(world_box, H_inv)
    pts = pixel_box.reshape(-1, 2).astype(int)

    # Draw the expanded grid boundary box[cite: 2]
    cv2.polylines(img, [pts], isClosed=True, color=(0, 255, 0), thickness=3)

    # Helper function to convert world mm to image pixels for custom markers and axes[cite: 2]
    def world_to_pixel(x, y):
        pt_world = np.array([x, y, 1.0], dtype=np.float32)
        pt_pixel = np.dot(H_inv, pt_world)
        return int(pt_pixel[0] / pt_pixel[2]), int(pt_pixel[1] / pt_pixel[2])

    # 2. Draw X and Y coordinate axes originating at (0, 0)[cite: 2]
    origin_px = world_to_pixel(0.0, 0.0)
    x_axis_px = world_to_pixel(40.0, 0.0)  # 40mm vector along X[cite: 2]
    y_axis_px = world_to_pixel(0.0, 40.0)  # 40mm vector along Y[cite: 2]

    cv2.line(img, origin_px, x_axis_px, (0, 0, 255), 3)
    cv2.putText(img, "X", (x_axis_px[0] + 10, x_axis_px[1]), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 0, 255), 2)

    cv2.line(img, origin_px, y_axis_px, (0, 255, 0), 3)
    cv2.putText(img, "Y", (y_axis_px[0], y_axis_px[1] - 10), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2)

    # 3. Label all four corners with their metric coordinates[cite: 2]
    corners = {
        "(0, 0) mm": (0.0, 0.0),
        f"({max_x:.0f}, 0) mm": (max_x, 0.0),
        f"({max_x:.0f}, {max_y:.0f}) mm": (max_x, max_y),
        f"(0, {max_y:.0f}) mm": (0.0, max_y)
    }

    for label, (wx, wy) in corners.items():
        px, py = world_to_pixel(wx, wy)
        cv2.circle(img, (px, py), 6, (0, 0, 255), -1)
        cv2.putText(img, label, (px - 50, py + 25), cv2.FONT_HERSHEY_SIMPLEX, 0.5, (0, 0, 255), 2, cv2.LINE_AA)

    cv2.imwrite(output_path, img)
    print(f"Saved expanded verification overlay to '{output_path}'.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Verify homography matrix by overlaying coordinate axes and grid bounds.")
    parser.add_argument("--image", type=str, default="calibration/calibration_capture.png", help="Path to input calibration image")
    parser.add_argument("--matrix", type=str, default="calibration/homography_matrix.npy", help="Path to homography matrix .npy file")
    parser.add_argument("--output", type=str, default="calibration/verification_overlay.png", help="Path to output verification image")
    parser.add_argument("--cam_matrix", type=str, default="camera_k_calibration/camera_matrix.npy", help="Path to camera matrix")
    parser.add_argument("--dist_coeffs", type=str, default="camera_k_calibration/dist_coeffs.npy", help="Path to distortion coefficients")
    
    args = parser.parse_args()
    verify_homography(
        args.image, 
        args.matrix, 
        args.output,
        args.cam_matrix,
        args.dist_coeffs
    )