import os
import random
import subprocess
import csv
import argparse

# Set up terminal argument parsing
parser = argparse.ArgumentParser(description="Batch process PNGs to 3D STLs.")
parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", 
                    help="Path to the folder containing input PNG images.")
parser.add_argument("-o", "--output_dir", type=str, default="output_stls", 
                    help="Path to the folder to save output STLs.")
parser.add_argument("--log", type=str, default="seed_log.csv", 
                    help="Name of the CSV log file.")

args = parser.parse_args()

input_dir = args.input_dir
output_dir = args.output_dir
log_file = args.log

# Path to the directory where generate_3d.py lives (relative to this script's new location)
generator_dir = "../Hunyuan 2.1"

# Ensure input directory exists before starting
if not os.path.exists(input_dir):
    print(f"Error: Input directory '{input_dir}' not found.")
    exit(1)

# Ensure the generator script actually exists where we expect it
if not os.path.exists(os.path.join(generator_dir, "generate_3d.py")):
    print(f"Error: Could not find generate_3d.py in '{generator_dir}'.")
    exit(1)

os.makedirs(output_dir, exist_ok=True)

with open(log_file, mode='a', newline='') as f:
    writer = csv.writer(f)
    if os.path.getsize(log_file) == 0:
        writer.writerow(["Image_Name", "Seed", "Output_File"])

    for filename in os.listdir(input_dir):
        if filename.lower().endswith(".png"):
            # Create ABSOLUTE paths so the generator script doesn't get confused by relative directories
            img_path = os.path.abspath(os.path.join(input_dir, filename))
            base_name = os.path.splitext(filename)[0]
            output_path = os.path.abspath(os.path.join(output_dir, f"{base_name}_recon.stl"))
            
            # Generates a pure integer between 1 and 9999999
            seed = random.randint(1, 9999999) 
            
            writer.writerow([filename, seed, output_path])
            f.flush() 
            
            print(f"\n--- Processing {filename} with seed {seed} ---")
            
            cmd = [
                "python", "generate_3d.py",
                "-i", img_path,
                "-o", output_path,
                "--steps", "75",
                "--guidance_scale", "9",
                "--octree_resolution", "400",
                "--num_chunks", "75000",
                "--target_faces", "20000",
                "--seed", str(seed)
            ]
            
            # We use 'cwd' (Current Working Directory) to trick generate_3d.py into 
            # thinking we ran the command from inside the "Hunyuan 2.1" folder.
            subprocess.run(cmd, cwd=generator_dir)

print(f"\nBatch processing complete. Seeds recorded in {log_file}")