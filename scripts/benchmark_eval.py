import os
import sys

# Silence onnxruntime telemetry warning before anything else loads
os.environ["ORT_DISABLE_TELEMETRY"] = "1"

import argparse
import re
import shutil
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description="Batch process 3D reconstruction evaluations.")
    # Required Parameter
    parser.add_argument("--gt-stl", type=str, required=True, help="Path to ground truth STL")
    
    # Optional Parameters 
    parser.add_argument("--aligned-in", type=str, default="bench_stls", help="Initial directory for aligned STLs")
    parser.add_argument("--aligned-out", type=str, default="bench_stls/aligned", help="Directory to move aligned STLs into")
    parser.add_argument("--synth-views", type=str, default="_synth_views", help="Directory containing rendered images")
    parser.add_argument("--calib-dir", type=str, default="brio_calib", help="Directory containing camera calibrations")
    parser.add_argument("--layer-height", type=float, default=0.2, help="Physical height per layer in mm")
    parser.add_argument("--eval-out", type=str, default="bench_eval", help="Directory for output evaluation plots")
    parser.add_argument("--log-file", type=str, default="bench_eval/consolidated_scoring_metrics.csv", help="Path to output CSV log")
    parser.add_argument("--script-path", type=str, default="scripts/align_and_score_synth_4.py", help="Path to the scoring script")
    
    # Fallback parameters for benchmark STLs without layer patterns
    parser.add_argument("--dummy-layer", type=int, default=1075, help="Fallback layer number for benchmarks")
    parser.add_argument("--dummy-setup", type=str, default="1", help="Fallback setup ID for benchmarks")

    args = parser.parse_args()

    # Dynamically import the target script to keep it in memory
    script_path = Path(args.script_path)
    if str(script_path.parent.absolute()) not in sys.path:
        sys.path.append(str(script_path.parent.absolute()))
    scoring_module = __import__(script_path.stem)

    # Resolve Paths
    aligned_in = Path(args.aligned_in)
    aligned_out = Path(args.aligned_out)
    synth_views = Path(args.synth_views)
    calib_dir = Path(args.calib_dir)
    eval_out = Path(args.eval_out)
    log_file = Path(args.log_file)
    
    # Create necessary directories
    aligned_out.mkdir(parents=True, exist_ok=True)
    eval_out.mkdir(parents=True, exist_ok=True)
    log_file.parent.mkdir(parents=True, exist_ok=True)

    # Move new STLs into the processing directory
    if aligned_in.exists():
        for stl_file in aligned_in.glob("*.stl"):
            shutil.move(str(stl_file), str(aligned_out / stl_file.name))

    stl_files = list(aligned_out.glob("*.stl"))
    if not stl_files:
        print(f"No STLs found in {aligned_out}")
        return

    pattern = re.compile(r"(Layer_(\d+)_(\d+))")

    for stl_path in stl_files:
        filename = stl_path.stem
        match = pattern.search(filename)
        
        if match:
            img_name = match.group(1)       
            layer_num = int(match.group(2)) 
            setup_id = match.group(3)       
        else:
            # Fallback for benchmark files (e.g., Empire_100_no_spire_missing_chunk)
            print(f"\nNo layer pattern found. Treating '{filename}' as a benchmark model.")
            img_name = f"Layer_{args.dummy_layer}_{args.dummy_setup}"
            layer_num = args.dummy_layer
            setup_id = args.dummy_setup

        # Map to specific files based on the extracted/fallback Setup ID
        img_path = synth_views / f"{img_name}.png"
        extrinsics_file = calib_dir / f"dummy_extrinsics_{setup_id}.npz"
        k_matrix = calib_dir / "camera_matrix_portrait.npy"
        dist_coeff = calib_dir / "dist_coeffs_portrait.npy"
        output_plot = eval_out / f"{filename}_eval.png"
        
        # Calculate Z-Travel
        print_z = layer_num * args.layer_height

        print("\n" + "-"*40)
        print(f"Processing: {filename}")
        print(f"Matching Image: {img_name}.png")
        print(f"Using Extrinsics: dummy_extrinsics_{setup_id}.npz")
        print(f"Z-Travel: {print_z:.2f} mm")
        print("-" * 40)

        # Pre-check for required files before attempting execution
        missing = []
        if not img_path.exists(): missing.append(str(img_path))
        if not extrinsics_file.exists(): missing.append(str(extrinsics_file))
        if not k_matrix.exists(): missing.append(str(k_matrix))
        if not Path(args.gt_stl).exists(): missing.append(args.gt_stl)
        
        if missing:
            print(f"ERROR: Missing files for {filename}:")
            for m in missing: print(f"  - {m}")
            continue

        # Override sys.argv to pass arguments to the imported module
        sys.argv = [
            script_path.name,
            "--img", str(img_path),
            "--gt", args.gt_stl,
            "--recon", str(stl_path),
            "--k_matrix", str(k_matrix),
            "--dist_coeff", str(dist_coeff),
            "--extrinsics", str(extrinsics_file),
            "--print_z", str(print_z),
            "--output", str(output_plot),
            "--csv_out", str(log_file)
        ]

        # Call the underlying evaluation script directly in memory
        try:
            scoring_module.main()
        except Exception as e:
            print(f"Error executing evaluation for {filename}: {e}")

if __name__ == "__main__":
    main()