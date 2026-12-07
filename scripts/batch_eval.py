import os
import sys

# Silence onnxruntime telemetry warning before anything else loads
os.environ["ORT_DISABLE_TELEMETRY"] = "1"

import argparse
import re
import shutil
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description="Batch process 3D reconstruction evaluations with optional static/dynamic extrinsics.")
    # Required Parameter
    parser.add_argument("--gt-stl", type=str, required=True, help="Path to ground truth STL")
    
    # Optional Parameters 
    parser.add_argument("--aligned-in", type=str, default="_aligned_results", help="Initial directory for aligned STLs")
    parser.add_argument("--aligned-out", type=str, default="_aligned_stls", help="Directory to move aligned STLs into")
    parser.add_argument("--synth-views", type=str, default="_synth_views", help="Directory containing rendered images")
    parser.add_argument("--calib-dir", type=str, default="brio_calib", help="Directory containing camera calibrations")
    parser.add_argument("--extrinsics", type=str, default=None, help="Path to a static extrinsics .npz file or directory containing physical extrinsics")
    parser.add_argument("--layer-height", type=float, default=0.2, help="Physical height per layer in mm")
    parser.add_argument("--eval-out", type=str, default="_aligned", help="Directory for output evaluation plots")
    parser.add_argument("--log-file", type=str, default="_logs/consolidated_scoring_metrics.csv", help="Path to output CSV log")
    parser.add_argument("--script-path", type=str, default="scripts/align_and_score_robust_4.py", help="Path to the scoring script")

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

    if aligned_in.exists():
        for stl_file in aligned_in.glob("aligned_*.stl"):
            shutil.move(str(stl_file), str(aligned_out / stl_file.name))

    stl_files = list(aligned_out.glob("aligned_*.stl"))
    if not stl_files:
        print(f"Found no STLs in {aligned_out}")
        return

    # Flexible pattern supporting both Layer_## and Layer_##_#
    pattern = re.compile(r"Layer_(\d+)(?:_(\d+))?")

    for stl_path in stl_files:
        filename = stl_path.stem
        match = pattern.search(filename)
        
        if not match:
            print(f"Skipping {filename}: Could not find 'Layer_##' pattern.")
            continue

        layer_num = int(match.group(1))
        sub_layer = match.group(2) if match.group(2) is not None else "0"
        
        # Find matching image file in synth_views (supports .png, .jpg, etc.)
        matching_images = list(synth_views.glob(f"Layer_{layer_num:02d}*.*"))
        if not matching_images:
            # Try unpadded fallback if needed
            matching_images = list(synth_views.glob(f"Layer_{layer_num}*.*"))
            
        if not matching_images:
            print(f"Skipping {filename}: No matching image found for layer {layer_num} in {synth_views}")
            continue
        
        # Pick the best matching image
        img_path = matching_images[0]
        for img in matching_images:
            if img.stem == filename.replace("aligned_", ""):
                img_path = img
                break

        img_name = img_path.stem
        k_matrix = calib_dir / "camera_matrix_portrait.npy"
        dist_coeff = calib_dir / "dist_coeffs_portrait.npy"
        output_plot = eval_out / f"{filename}_eval.png"
        
        # Determine Extrinsics: Handles single file or directory of physical extrinsics
        extrinsics_arg = args.extrinsics
        if extrinsics_arg:
            ext_path = Path(extrinsics_arg)
            if ext_path.is_dir():
                possible_exts = list(ext_path.glob(f"*{img_name}*.npz")) + list(ext_path.glob(f"*Layer_{layer_num:02d}*.npz"))
                extrinsics_file = possible_exts[0] if possible_exts else (ext_path / f"{img_name}.npz")
            else:
                extrinsics_file = ext_path
        else:
            setup_id = match.group(2) if match.group(2) is not None else "1"
            extrinsics_file = calib_dir / f"dummy_extrinsics_{setup_id}.npz"

        # Calculate Z-Travel
        print_z = layer_num * args.layer_height

        print("\n" + "-"*40)
        print(f"Processing: {filename}")
        print(f"Matching Image: {img_path.name}")
        print(f"Using Extrinsics: {extrinsics_file}")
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