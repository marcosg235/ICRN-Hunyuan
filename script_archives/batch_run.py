import os
import random
import subprocess
import csv
import argparse
import datetime
import re

# Set up terminal argument parsing
parser = argparse.ArgumentParser(description="Batch process PNGs to 3D STLs with adaptive face ratio scaling and timestamp logging.")
parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", 
                    help="Path to the folder containing input PNG images.")
parser.add_argument("-o", "--output_dir", type=str, default="output_stls", 
                    help="Path to the folder to save output STLs.")
parser.add_argument("--log", type=str, default="reconstruction_log.csv", 
                    help="Name of the CSV log file.")
parser.add_argument("--reference_stl", type=str, default=os.path.abspath("STLs/Empire_25.stl"),
                    help="Path to ground truth reference STL for OBB footprint anchoring.")
parser.add_argument("--face_ratio", type=float, default=2.15,
                    help="Adaptive multiplier relative to proportional ground truth face count.")
parser.add_argument("--seed", type=int, default=None,
                    help="Optional fixed seed for generation (randomly generated per image if not provided).")

args = parser.parse_args()

input_dir = args.input_dir
output_dir = args.output_dir
log_file = args.log
reference_stl = os.path.abspath(args.reference_stl)
face_ratio = args.face_ratio
fixed_seed = args.seed

# Path to the directory where your generator script lives
generator_dir = os.path.dirname(os.path.abspath(__file__))
generator_script = "generate_3d.py"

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

os.makedirs(output_dir, exist_ok=True)

# Create log directory if it doesn't exist
log_dir = os.path.dirname(log_file)
if log_dir:
    os.makedirs(log_dir, exist_ok=True)

file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0

with open(log_file, mode='a', newline='') as f:
    writer = csv.writer(f)
    
    # Update header to track Calculated Target Faces instead of Face Ratio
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
            "Calculated_Target_Faces", 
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
                "--face_ratio", str(face_ratio),
                "--seed", str(seed),
                "--swap_yz"
            ]
            
            # Execute subprocess while streaming output to capture dynamically calculated faces
            process = subprocess.Popen(cmd, cwd=generator_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            
            target_faces_logged = "Error/Skipped"
            
            # Read terminal output line-by-line in real-time
            for line in process.stdout:
                print(line, end="")  # Stream directly to terminal so you can monitor progress
                
                # Regex match for "Target Faces: 12345" or "Target Faces -> 12345"
                match = re.search(r'Target Faces[ :->]+(\d+)', line)
                if match:
                    target_faces_logged = match.group(1)
            
            process.wait()
            
            # Write to CSV AFTER execution so the dynamic target faces variable is populated
            writer.writerow([
                filename, 
                seed, 
                timestamp,
                output_path, 
                STEPS, 
                GUIDANCE_SCALE, 
                OCTREE_RESOLUTION, 
                NUM_CHUNKS, 
                target_faces_logged, 
                reference_stl
            ])
            f.flush() 

print(f"\nBatch processing complete. Target face counts have been successfully captured and recorded in {log_file}")