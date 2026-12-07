import argparse
from pathlib import Path
import numpy as np

def rotate_intrinsics_90_clockwise(k_matrix_path, dist_path, old_height=1080):
    k_path = Path(k_matrix_path)
    dist_path_obj = Path(dist_path)
    
    # Define output paths in the exact same directories as the inputs
    out_k_path = k_path.parent / f"{k_path.stem}_portrait.npy"
    out_dist_path = dist_path_obj.parent / f"{dist_path_obj.stem}_portrait.npy"
    
    # Load existing NumPy arrays
    K = np.load(k_path)
    dist = np.load(dist_path_obj)
    
    fx = K[0, 0]
    fy = K[1, 1]
    cx = K[0, 2]
    cy = K[1, 2]
    
    # 90-degree clockwise transformation for the K matrix
    fx_new = fy
    fy_new = fx
    cx_new = old_height - cy
    cy_new = cx
    
    K_new = np.array([
        [fx_new, 0.0, cx_new],
        [0.0, fy_new, cy_new],
        [0.0,    0.0,    1.0]
    ], dtype=np.float32)
    
    # Transform distortion coefficients
    dist_new = dist.copy()
    if len(dist_new) >= 4:
        p1 = dist_new[2]
        p2 = dist_new[3]
        dist_new[2] = -p2
        dist_new[3] = -p1
            
    # Save the rotated arrays to the same folders
    np.save(out_k_path, K_new)
    np.save(out_dist_path, dist_new)
    
    print("Successfully rotated camera calibration!")
    print(f"  - New K Matrix -> {out_k_path}")
    print(f"  - New Dist Coeffs -> {out_dist_path}")

def main():
    parser = argparse.ArgumentParser(description="Rotate camera intrinsics 90 degrees clockwise for portrait orientation.")
    parser.add_argument("--k-matrix", required=True, help="Path to input K matrix .npy file")
    parser.add_argument("--dist-coeff", required=True, help="Path to input distortion coefficients .npy file")
    parser.add_argument("--old-height", type=int, default=1080, help="Original landscape image height (default: 1080)")
    
    args = parser.parse_args()
    rotate_intrinsics_90_clockwise(args.k_matrix, args.dist_coeff, args.old_height)

if __name__ == "__main__":
    main()