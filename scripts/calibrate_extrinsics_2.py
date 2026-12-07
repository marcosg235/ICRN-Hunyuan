import cv2
import numpy as np
import argparse
import os

def main():
    parser = argparse.ArgumentParser(description="Extract and save physical camera extrinsics from a checkerboard image.")
    parser.add_argument("--img", type=str, required=True, help="Path to the captured checkerboard image")
    parser.add_argument("--k_matrix", type=str, default="brio_calib/camera_matrix_portrait.npy", help="Path to camera_matrix.npy")
    parser.add_argument("--dist_coeff", type=str, default="brio_calib/dist_coeffs_portrait.npy", help="Path to dist_coeffs.npy")
    parser.add_argument("--board_w", type=int, required=True, help="Number of INNER corners horizontally")
    parser.add_argument("--board_h", type=int, required=True, help="Number of INNER corners vertically")
    parser.add_argument("--square_size", type=float, required=True, help="Size of a single square in mm")
    parser.add_argument("--calib_z_drop", type=float, default=0.0, help="Exact Z-height readout from printer")
    parser.add_argument("--output", type=str, default="brio_calib/_physical_extrinsics.npz", help="Path to save locked extrinsics")
    parser.add_argument("--annotated_out", type=str, default="brio_calib/_calibration_reference.jpg", help="Path to save marked image")
    # Set default to False; passing --show enables saving the annotated image file
    parser.add_argument("--show", action="store_true", default=False, help="Save annotated reference image with target point")
    args = parser.parse_args()

    # 1. Load Camera Intrinsics
    K = np.load(args.k_matrix)
    dist = np.load(args.dist_coeff)

    # 2. Define 3D corner coordinates centered at (0, 0, 0)
    objp = np.zeros((args.board_w * args.board_h, 3), np.float32)
    objp[:, :2] = np.mgrid[0:args.board_w, 0:args.board_h].T.reshape(-1, 2) * args.square_size
    objp[:, 0] -= (args.board_w - 1) * args.square_size / 2.0
    objp[:, 1] -= (args.board_h - 1) * args.square_size / 2.0

    # 3. Read image
    img = cv2.imread(args.img)
    if img is None:
        raise FileNotFoundError(f"Could not load image {args.img}")
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

    # 4. Detect inner corners
    ret, corners = cv2.findChessboardCorners(gray, (args.board_w, args.board_h), None)
    if not ret:
        raise ValueError(f"Could not detect {args.board_w}x{args.board_h} inner corners. Check board dimensions.")

    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.001)
    corners_refined = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)

    # 5. Solve Deterministic PnP
    success, rvec, tvec = cv2.solvePnP(objp, corners_refined, K, dist, flags=cv2.SOLVEPNP_SQPNP)
    if not success:
        raise RuntimeError("PnP alignment failed.")

    # 6. Annotate and save the reference image only if --show is passed
    if args.show:
        annotated = img.copy()
        RED = (0, 0, 255)

        # Define 3D origin and axis tips (length = 30mm)
        axis_length = 30.0
        points_3d = np.array([
            [0.0, 0.0, 0.0],                # Origin [0]
            [axis_length, 0.0, 0.0],        # Original X tip [1]
            [0.0, axis_length, 0.0],        # Original Y tip (Flat Depth) [2]
            [0.0, 0.0, axis_length],        # Original Z tip (Normal/Vertical) [3]
            [axis_length + 5.0, 0.0, 0.0],  # Label X [4]
            [0.0, axis_length + 5.0, 0.0],  # Label Y [5]
            [0.0, 0.0, axis_length + 5.0]   # Label Z [6]
        ], dtype=np.float32)

        # Project all 3D points to 2D image coordinates
        pts_2d, _ = cv2.projectPoints(points_3d, rvec, tvec, K, dist)
        pts_2d = np.round(pts_2d.reshape(-1, 2)).astype(int)

        pt_origin = tuple(pts_2d[0])
        
        # Draw X (Red - Horizontal/Lateral)
        cv2.line(annotated, pt_origin, tuple(pts_2d[1]), (0, 0, 255), 4) 
        cv2.putText(annotated, "X", tuple(pts_2d[4]), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 0, 255), 2, cv2.LINE_AA)

        # SWAP: Draw the Original Z Normal as Y (Green - Vertical)
        cv2.line(annotated, pt_origin, tuple(pts_2d[3]), (0, 255, 0), 4)
        cv2.putText(annotated, "Y", tuple(pts_2d[6]), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2, cv2.LINE_AA)

        # SWAP: Draw the Original Y Depth as Z (Blue - Depth)
        cv2.line(annotated, pt_origin, tuple(pts_2d[2]), (255, 0, 0), 4)
        cv2.putText(annotated, "Z", tuple(pts_2d[5]), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 0, 0), 2, cv2.LINE_AA)

        
        # Origin on board surface (Z = 0)
        origin_board_3d = np.array([[0.0, 0.0, 0.0]], dtype=np.float32)
        img_pt_board, _ = cv2.projectPoints(origin_board_3d, rvec, tvec, K, dist)
        center_board = tuple(np.round(img_pt_board[0].ravel()).astype(int))

        cv2.circle(annotated, center_board, 8, RED, 2)
        cv2.drawMarker(annotated, center_board, RED, markerType=cv2.MARKER_CROSS, markerSize=24, thickness=2)
        cv2.putText(annotated, "Board Center (0,0)", (center_board[0] + 15, center_board[1] - 10),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.7, RED, 2, cv2.LINE_AA)

        # Shifted origin if calib_z_drop is used
        if args.calib_z_drop > 0:
            origin_nozzle_3d = np.array([[0.0, 0.0, -args.calib_z_drop]], dtype=np.float32)
            img_pt_nozzle, _ = cv2.projectPoints(origin_nozzle_3d, rvec, tvec, K, dist)
            center_nozzle = tuple(np.round(img_pt_nozzle[0].ravel()).astype(int))

            cv2.circle(annotated, center_nozzle, 8, RED, 2)
            cv2.drawMarker(annotated, center_nozzle, RED, markerType=cv2.MARKER_TILTED_CROSS, markerSize=24, thickness=2)
            cv2.putText(annotated, "Projected Z=0 (Bed at Home)", (center_nozzle[0] + 15, center_nozzle[1] + 25),
                        cv2.FONT_HERSHEY_SIMPLEX, 0.7, RED, 2, cv2.LINE_AA)

        os.makedirs(os.path.dirname(args.annotated_out), exist_ok=True)
        cv2.imwrite(args.annotated_out, annotated)
        print(f"Annotated reference image saved to: {args.annotated_out}")

    # 7. Physical origin correction
    R, _ = cv2.Rodrigues(rvec)
    
    if args.calib_z_drop > 0:
        print(f"Captured at Z={args.calib_z_drop}mm. Correcting physical origin back to bed home (Z=0)...")
        world_offset = np.array([[0.0], [0.0], [-args.calib_z_drop]], dtype=np.float32)
        tvec = tvec + (R @ world_offset)

    # 8. Save extrinsics
    os.makedirs(os.path.dirname(args.output), exist_ok=True)
    np.savez(args.output, rvec=rvec, tvec=tvec, R=R)

    print(f"\nExtrinsics saved to: {args.output}")
    print(f"Final True Z-Distance to Bed Home: {tvec[2][0]:.2f} mm")

if __name__ == "__main__":
    main()
