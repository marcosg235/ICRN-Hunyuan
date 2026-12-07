# unified_batch_pipeline_2.py
import argparse
import sys
import os
import torch
import gc
import time
import csv
import random
from PIL import Image
import trimesh
import numpy as np
from pathlib import Path

# Inject explicit absolute path for Hunyuan3D pipeline
sys.path.insert(0, '/home/marcosg2/ME470/Hunyuan 2.1/hy3dshape')
from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline

def main():
    parser = argparse.ArgumentParser(description="In-Memory Batch 3D Generation Pipeline (Optimized for H200)")
    parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", help="Path to input PNG images.")
    parser.add_argument("-o", "--output_dir", type=str, default="output_stls", help="Path to save output STLs.")
    parser.add_argument("--log", type=str, default="reconstruction_log.csv", help="Name of the CSV log file.")
    parser.add_argument("--reference_stl", type=str, default=os.path.abspath("STLs/Empire_100.stl"))
    parser.add_argument("--face_ratio", type=float, default=2.15)
    parser.add_argument("--seed", type=int, default=None)
    parser.add_argument("--steps", type=int, default=35)
    parser.add_argument("--octree_resolution", type=int, default=280)
    parser.add_argument("--num_chunks", type=int, default=100000)
    parser.add_argument("--swap_yz", action="store_true", default=True)
    args = parser.parse_args()

    input_dir = os.path.abspath(args.input_dir)
    output_dir = os.path.abspath(args.output_dir)
    log_file = os.path.abspath(args.log)
    
    os.makedirs(output_dir, exist_ok=True)
    if os.path.dirname(log_file):
        os.makedirs(os.path.dirname(log_file), exist_ok=True)

    # 1. Prepare CSV Log Header
    file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0
    if not file_exists:
        with open(log_file, mode='a', newline='') as f:
            csv.writer(f).writerow([
                "Image_Name", "Seed", "Duration_Sec", "Output_File", "Steps", 
                "Guidance_Scale", "Octree_Resolution", "Num_Chunks", 
                "Calculated_Target_Faces", "Reference_STL"
            ])

    # 2. Load and Align Reference GT
    print(f"[*] Loading reference ground truth mesh from: {args.reference_stl}")
    ref_mesh = trimesh.load(args.reference_stl)
    
    gt_faces = len(ref_mesh.faces)
    ref_area = ref_mesh.area
    
    _, gt_extents_2d = trimesh.bounds.oriented_bounds_2D(ref_mesh.vertices[:, :2])
    target_xy_extent = float(np.mean(gt_extents_2d))
    
    print(f"    -> True Footprint: {target_xy_extent:.2f}mm | Faces: {gt_faces} | Area: {ref_area:.2f}mm^2")

    # 3. Load Pipeline to VRAM ONCE in bfloat16 for H200 Tensor Cores
    print("\n[*] Booting Hunyuan3D Pipeline into VRAM (bfloat16 precision)...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(
        "tencent/Hunyuan3D-2.1", 
        torch_dtype=torch.bfloat16
    )
    shape_pipeline.to("cuda")
    print("    -> Pipeline successfully loaded.\n")

    # 4. Iterate over images in memory
    png_files = [f for f in os.listdir(input_dir) if f.lower().endswith(".png")]
    print(f"[*] Found {len(png_files)} images. Starting fast in-memory batch processing...\n")

    for idx, filename in enumerate(png_files, 1):
        img_path = os.path.join(input_dir, filename)
        output_path = os.path.join(output_dir, f"{os.path.splitext(filename)[0]}_recon.stl")
        seed = args.seed if args.seed is not None else random.randint(1, 9999999)
        
        print(f"--- [{idx}/{len(png_files)}] Processing: {filename} (Seed: {seed}) ---")
        start_time = time.time()

        try:
            input_image = Image.open(img_path).convert("RGB")
            
            mesh = shape_pipeline(
                image=input_image,
                num_inference_steps=args.steps,
                guidance_scale=9.0,
                seed=seed,
                octree_resolution=args.octree_resolution,
                num_chunks=args.num_chunks
            )[0]

            loaded_mesh = trimesh.Trimesh(vertices=mesh.vertices, faces=mesh.faces, process=True)

            components = loaded_mesh.split(only_watertight=False)
            if len(components) > 0:
                loaded_mesh = max(components, key=lambda m: len(m.faces))

            if args.swap_yz:
                loaded_mesh.vertices[:, [1, 2]] = loaded_mesh.vertices[:, [2, 1]]

            # ── Footprint Scale First ──
            loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
            _, final_extents_2d = trimesh.bounds.oriented_bounds_2D(loaded_mesh.vertices[:, :2])
            final_xy_extent = float(np.mean(final_extents_2d))
            
            if final_xy_extent > 0:
                loaded_mesh.apply_scale(target_xy_extent / final_xy_extent)
            loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid

            # ── Area-Based Target Face Logic with Partition Floor ──
            native_faces = len(loaded_mesh.faces)
            raw_area = loaded_mesh.area
            
            partition_percentage = min(1.0, max(0.01, raw_area / ref_area))
            base_partition_faces = gt_faces * partition_percentage
            calculated_target_faces = int(base_partition_faces * args.face_ratio)
            
            # Floor (2.15x Partition) & Ceiling (50k)
            min_allowed_faces = int(base_partition_faces * 2.15)
            if calculated_target_faces < min_allowed_faces:
                calculated_target_faces = min_allowed_faces
                
            max_allowed_faces = 50000
            if calculated_target_faces > max_allowed_faces:
                calculated_target_faces = max_allowed_faces
            
            print(f"    -> Native Faces: {native_faces} | Target Faces: {calculated_target_faces} (Floor: {min_allowed_faces})")

            if native_faces > calculated_target_faces:
                try:
                    import fast_simplification
                    reduction = 1.0 - (calculated_target_faces / native_faces)
                    v_opt, f_opt = fast_simplification.simplify(
                        loaded_mesh.vertices, loaded_mesh.faces, target_reduction=reduction
                    )
                    loaded_mesh = trimesh.Trimesh(vertices=v_opt, faces=f_opt)
                except ImportError:
                    print("    -> [Warning] fast-simplification missing. Using slow trimesh decimation.")
                    loaded_mesh = loaded_mesh.simplify_quadric_decimation(calculated_target_faces)

            loaded_mesh.export(output_path)
            duration = round(time.time() - start_time, 2)
            print(f"    -> Success: Exported in {duration}s\n")

            with open(log_file, mode='a', newline='') as f:
                csv.writer(f).writerow([
                    filename, seed, duration, output_path, args.steps, 
                    9.0, args.octree_resolution, args.num_chunks, 
                    calculated_target_faces, args.reference_stl
                ])

        except Exception as e:
            duration = round(time.time() - start_time, 2)
            print(f"    -> FAILED after {duration}s: {e}\n")

        finally:
            if 'mesh' in locals(): del mesh
            if 'loaded_mesh' in locals(): del loaded_mesh
            if 'input_image' in locals(): del input_image
            torch.cuda.empty_cache()
            gc.collect()

    print(f"[*] Batch complete. Log saved to {log_file}")

if __name__ == "__main__":
    main()