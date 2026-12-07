# batch_run_2.py
import os
import random
import subprocess
import csv
import argparse
import datetime
import re

# Set up terminal argument parsing
parser = argparse.ArgumentParser(description="Batch process PNGs to 3D STLs with spatial-bounding decimation and logging.")
parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", 
                    help="Path to the folder containing input PNG images.")
parser.add_argument("-o", "--output_dir", type=str, default="output_stls", 
                    help="Path to the folder to save output STLs.")
parser.add_argument("--log", type=str, default="reconstruction_log_2.csv", 
                    help="Name of the CSV log file.")
parser.add_argument("--reference_stl", type=str, default=os.path.abspath("STLs/Empire_25.stl"),
                    help="Path to ground truth reference STL for OBB footprint anchoring.")
parser.add_argument("--spatial_tolerance", type=float, default=0.2,
                    help="Maximum allowable geometric deviation in mm for decimation.")
parser.add_argument("--seed", type=int, default=None,
                    help="Optional fixed seed for generation (randomly generated per image if not provided).")

args = parser.parse_args()

input_dir = args.input_dir
output_dir = args.output_dir
log_file = args.log
reference_stl = os.path.abspath(args.reference_stl)
spatial_tolerance = args.spatial_tolerance
fixed_seed = args.seed

# Point to the updated generator script
generator_dir = os.path.dirname(os.path.abspath(__file__))
generator_script = "generate_3d_2.py"

# Define standard high-fidelity reconstruction parameters
STEPS = "75"
GUIDANCE_SCALE = "9.0"
OCTREE_RESOLUTION = "400"
NUM_CHUNKS = "100000"

if not os.path.exists(input_dir):
    print(f"Error: Input directory '{input_dir}' not found.")
    exit(1)

if not os.path.exists(os.path.join(generator_dir, generator_script)):
    print(f"Error: Could not find {generator_script} in '{generator_dir}'.")
    exit(1)

os.makedirs(output_dir, exist_ok=True)

log_dir = os.path.dirname(log_file)
if log_dir:
    os.makedirs(log_dir, exist_ok=True)

file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0

with open(log_file, mode='a', newline='') as f:
    writer = csv.writer(f)
    
    # Update header to track Spatial Tolerance and the resulting Final Faces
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
            "Spatial_Tolerance_mm",
            "Final_Faces", 
            "Reference_STL"
        ])

    for filename in os.listdir(input_dir):
        if filename.lower().endswith(".png"):
            img_path = os.path.abspath(os.path.join(input_dir, filename))
            base_name = os.path.splitext(filename)[0]
            output_path = os.path.abspath(os.path.join(output_dir, f"{base_name}_recon.stl"))
            
            seed = fixed_seed if fixed_seed is not None else random.randint(1, 9999999) 
            timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
            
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
                "--spatial_tolerance", str(spatial_tolerance),
                "--seed", str(seed),
                "--swap_yz"
            ]
            
            process = subprocess.Popen(cmd, cwd=generator_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            
            final_faces_logged = "Error/Skipped"
            
            for line in process.stdout:
                print(line, end="")
                
                # Regex match for "Final Faces: 12345" output by the Open3D block
                match = re.search(r'Final Faces[ :->]+(\d+)', line)
                if match:
                    final_faces_logged = match.group(1)
            
            process.wait()
            
            writer.writerow([
                filename, 
                seed, 
                timestamp,
                output_path, 
                STEPS, 
                GUIDANCE_SCALE, 
                OCTREE_RESOLUTION, 
                NUM_CHUNKS, 
                spatial_tolerance,
                final_faces_logged, 
                reference_stl
            ])
            f.flush() 

print(f"\nBatch processing complete. Mesh metrics captured and recorded in {log_file}")