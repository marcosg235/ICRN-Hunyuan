import os
import random
import subprocess
import csv
import argparse
import datetime
import trimesh

# Set up terminal argument parsing
parser = argparse.ArgumentParser(description="Batch process PNGs to 3D STLs with adaptive face ratio scaling and timestamp logging.")
parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", 
                    help="Path to the folder containing input PNG images.")
parser.add_argument("-o", "--output_dir", type=str, default="output_stls", 
                    help="Path to the folder to save output STLs.")
parser.add_argument("--log", type=str, default="reconstruction_log.csv", 
                    help="Name of the CSV log file.")
parser.add_argument("--reference_stl", type=str, default=os.path.abspath("STLs/Empire_25.stl"),
                    help="Path to ground truth reference STL for adaptive face calculations.")
parser.add_argument("--face_ratio", type=float, default=2.15,
                    help="Adaptive multiplier relative to reference face count (default: 2.15).")
parser.add_argument("--seed", type=int, default=None,
                    help="Optional fixed seed for generation (randomly generated per image if not provided).")

args = parser.parse_args()

input_dir = args.input_dir
output_dir = args.output_dir
log_file = args.log
reference_stl = os.path.abspath(args.reference_stl)
face_ratio = args.face_ratio
fixed_seed = args.seed

# Path to the directory where your updated generator script lives
generator_dir = "../Hunyuan 2.1"
generator_script = "generate_3d_4.py"  # Replace with your actual updated filename

# Define standard high-fidelity reconstruction parameters
STEPS = "75"
GUIDANCE_SCALE = "9.0"
OCTREE_RESOLUTION = "400"
NUM_CHUNKS = "90000"

# Ensure input directory exists before starting
if not os.path.exists(input_dir):
    print(f"Error: Input directory '{input_dir}' not found.")
    exit(1)

# Ensure the generator script actually exists where we expect it
if not os.path.exists(os.path.join(generator_dir, generator_script)):
    print(f"Error: Could not find {generator_script} in '{generator_dir}'.")
    exit(1)

# Dynamically calculate adaptive target faces from ground truth reference STL
print(f"Inspecting reference ground truth mesh at: {reference_stl}")
try:
    ref_mesh = trimesh.load(reference_stl)
    ref_faces = len(ref_mesh.faces)
    calculated_target_faces = int(ref_faces * face_ratio)
    print(f"Reference Faces: {ref_faces} | Adaptive Ratio ({face_ratio}x) -> Target Faces: {calculated_target_faces}")
except Exception as e:
    calculated_target_faces = 20000
    print(f"Warning: Could not load reference STL ({e}). Falling back to default target_faces={calculated_target_faces}")

os.makedirs(output_dir, exist_ok=True)

file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0

with open(log_file, mode='a', newline='') as f:
    writer = csv.writer(f)
    
    if not file_exists:
        writer.writerow([
            "Image_Name", 
            "Seed", 
            "Timestamp",
            "Output_File", 
            "Steps", 
            "Guidance_Scale", 
            "Octree_Resolution", 
            "Num_Chunks", 
            "Target_Faces", 
            "Reference_STL"
        ])

    for filename in os.listdir(input_dir):
        if filename.lower().endswith(".png"):
            img_path = os.path.abspath(os.path.join(input_dir, filename))
            base_name = os.path.splitext(filename)[0]
            output_path = os.path.abspath(os.path.join(output_dir, f"{base_name}_recon.stl"))
            
            # Use fixed seed if provided via CLI, otherwise randomize per image
            seed = fixed_seed if fixed_seed is not None else random.randint(1, 9999999) 
            timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
            
            writer.writerow([
                filename, 
                seed, 
                timestamp,
                output_path, 
                STEPS, 
                GUIDANCE_SCALE, 
                OCTREE_RESOLUTION, 
                NUM_CHUNKS, 
                calculated_target_faces, 
                reference_stl
            ])
            f.flush() 
            
            print(f"\n--- Processing {filename} at {timestamp} with seed {seed} ---")
            
            cmd = [
                "python", generator_script,
                "-i", img_path,
                "-o", output_path,
                "--steps", STEPS,
                "--guidance_scale", GUIDANCE_SCALE,
                "--octree_resolution", OCTREE_RESOLUTION,
                "--num_chunks", NUM_CHUNKS,
                "--reference_stl", reference_stl,
                "--target_faces", str(calculated_target_faces),
                "--seed", str(seed),
                "--swap_yz"
            ]
            
            subprocess.run(cmd, cwd=generator_dir)

print(f"\nBatch processing complete. Timestamps, parameters, and calculated target faces ({calculated_target_faces}) recorded in {log_file}")