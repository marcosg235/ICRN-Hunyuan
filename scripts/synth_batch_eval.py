import os
import sys

# Silence onnxruntime telemetry warning before anything else loads
os.environ["ORT_DISABLE_TELEMETRY"] = "1"

import argparse
import re
import shutil
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description="Batch process Decoupled 3D reconstruction evaluations.")
    # Required Parameter
    parser.add_argument("--gt-stl", type=str, required=True, help="Path to ground truth STL")
    
    # Optional Parameters 
    # CHANGED: Defaulting to the raw recon output directory since we skip meshalign
    parser.add_argument("--recon-dir", type=str, default="_recon_stls", help="Directory containing raw Hunyuan STLs")
    parser.add_argument("--synth-views", type=str, default="_synth_views", help="Directory containing rendered images")
    parser.add_argument("--calib-dir", type=str, default="brio_calib", help="Directory containing camera calibrations")
    parser.add_argument("--layer-height", type=float, default=0.2, help="Physical height per layer in mm")
    parser.add_argument("--eval-out", type=str, default="_aligned_evals", help="Directory for output evaluation plots")
    parser.add_argument("--log-file", type=str, default="_logs/consolidated_scoring_metrics.csv", help="Path to output CSV log")
    # CHANGED: Point to the new decoupled script
    parser.add_argument("--script-path", type=str, default="scripts/align_and_score_synth_5.py", help="Path to the scoring script")

    args = parser.parse_args()

    # Dynamically import the target script to keep it in memory
    script_path = Path(args.script_path)
    if str(script_path.parent.absolute()) not in sys.path:
        sys.path.append(str(script_path.parent.absolute()))
    scoring_module = __import__(script_path.stem)

    # Resolve Paths
    recon_dir = Path(args.recon_dir)
    synth_views = Path(args.synth_views)
    calib_dir = Path(args.calib_dir)
    eval_out = Path(args.eval_out)
    log_file = Path(args.log_file)
    
    # Create necessary directories
    eval_out.mkdir(parents=True, exist_ok=True)
    log_file.parent.mkdir(parents=True, exist_ok=True)

    stl_files = list(recon_dir.glob("*_recon.stl"))
    if not stl_files:
        print(f"No STLs found in {recon_dir}")
        return

    # CHANGED: Regex to capture the exact image prefix and the Layer/Setup IDs
    pattern = re.compile(r"(Layer_(\d+)_(\d+))_recon")

    for stl_path in stl_files:
        filename = stl_path.stem
        match = pattern.search(filename)
        
        if not match:
            print(f"Skipping {filename}: Could not find matching 'isolated_Layer_###_#' pattern.")
            continue

        img_name = match.group(1)       
        layer_num = int(match.group(2)) 
        setup_id = match.group(3)       

        # Map to specific files based on the extracted Setup ID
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
            "--csv_out", str(log_file),
            "-q" # Run quietly to prevent terminal spam during batches
        ]

        # Call the underlying evaluation script directly in memory
        try:
            scoring_module.main()
        except Exception as e:
            print(f"Error executing evaluation for {filename}: {e}")

if __name__ == "__main__":
    main()