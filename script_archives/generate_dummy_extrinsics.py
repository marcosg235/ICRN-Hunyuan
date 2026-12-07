import argparse
import os
import cv2
import numpy as np

def main():
    parser = argparse.ArgumentParser(description="Generate camera extrinsics (.npz) for 3D printer inspection.")
    parser.add_argument("--azim", type=float, default=140.0, help="Azimuth angle in degrees")
    parser.add_argument("--pitch", type=float, default=45.0, help="Pitch angle in degrees")
    parser.add_argument("--cam_r", type=float, default=167.0, help="Camera radial distance from origin")
    parser.add_argument("--cam_z", type=float, default=50.0, help="Camera Z coordinate")
    parser.add_argument("--output", type=str, default="brio_calib/dummy_extrinsics.npz", help="Output path for the .npz file")
    
    args = parser.parse_args()

    azim = np.radians(args.azim)
    pitch = np.radians(args.pitch)

    # 1. Define Camera Location in World Space (C_w)
    cam_x = args.cam_r * np.cos(azim)
    cam_y = args.cam_r * np.sin(azim)
    C_w = np.array([cam_x, cam_y, args.cam_z], dtype=np.float32)

    # 2. Build OpenCV Rotation Matrix (R)
    # Forward vector looking at the origin (0,0,0)
    forward = np.array([
        -np.cos(pitch) * np.cos(azim),
        -np.cos(pitch) * np.sin(azim),
        -np.sin(pitch)
    ], dtype=np.float32)
    
    world_up = np.array([0.0, 0.0, 1.0], dtype=np.float32)
    
    right = np.cross(forward, world_up)
    right /= np.linalg.norm(right)
    
    cam_up = np.cross(right, forward)
    
    # R_look transforms world points to the camera's local orientation
    R = np.vstack([right, -cam_up, forward])

    # 3. Calculate Translation Vector (tvec = -R * C_w)
    tvec = -R @ C_w
    tvec = tvec.reshape(3, 1)

    # 4. Convert Rotation Matrix to Rotation Vector (rvec)
    rvec, _ = cv2.Rodrigues(R)

    # Save to standard calibration path
    os.makedirs(os.path.dirname(args.output), exist_ok=True)
    np.savez(args.output, rvec=rvec, tvec=tvec, R=R)

    print(f"Successfully generated dummy extrinsics at: {args.output}")
    print(f"Config -> Azim: {args.azim}°, Pitch: {args.pitch}°, Radius: {args.cam_r}, Z: {args.cam_z}")
    print("\nRotation Matrix (R):")
    print(np.array2string(R, precision=4, suppress_small=True))
    print(f"\nTranslation Vector (tvec):\n{tvec.flatten()}")

if __name__ == "__main__":
    main()