# unified_batch_pipeline_3.py
import argparse
import sys
import os

# --- 1. ENFORCE CUBLAS WORKSPACE CONFIG BEFORE PYTORCH IMPORT ---
os.environ['CUBLAS_WORKSPACE_CONFIG'] = ':4096:8'

import torch
import gc
import time
import csv
import random
from PIL import Image
import trimesh
import numpy as np
import open3d as o3d
from pathlib import Path

# Inject explicit absolute path for Hunyuan3D pipeline
sys.path.insert(0, '/home/marcosg2/ME470/Hunyuan 2.1/hy3dshape')
from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline

def main():
    parser = argparse.ArgumentParser(description="In-Memory Batch 3D Generation Pipeline with Strict Determinism & Decimated Faces Logging")
    parser.add_argument("-i", "--input_dir", type=str, default="SynthViews/depth", help="Path to input PNG images.")
    parser.add_argument("-o", "--output_dir", type=str, default="output_stls", help="Path to save output STLs.")
    parser.add_argument("--log", type=str, default="reconstruction_log_3.csv", help="Name of the CSV log file.")
    parser.add_argument("--reference_stl", type=str, default=os.path.abspath("STLs/Empire_100.stl"))
    parser.add_argument("--spatial_tolerance", type=float, default=0.2, help="Maximum allowable geometric deviation in mm for Open3D voxel clustering.")
    parser.add_argument("--seed", type=int, default=None)
    parser.add_argument("--steps", type=int, default=75)
    parser.add_argument("--guidance_scale", type=float, default=9.0)
    parser.add_argument("--octree_resolution", type=int, default=400)
    parser.add_argument("--num_chunks", type=int, default=100000)
    parser.add_argument("--swap_yz", action="store_true", default=True)
    args = parser.parse_args()

    # --- 2. ENFORCE STRICT DETERMINISM & ACCELERATED SDPA ---
    if args.seed is not None:
        os.environ['PYTHONHASHSEED'] = str(args.seed)
        random.seed(args.seed)
        np.random.seed(args.seed)
        torch.manual_seed(args.seed)
        torch.cuda.manual_seed_all(args.seed)
        torch.backends.cudnn.deterministic = True
        torch.backends.cudnn.benchmark = False
        torch.use_deterministic_algorithms(True, warn_only=True)
        torch.backends.cuda.enable_flash_sdp(True)
        torch.backends.cuda.enable_mem_efficient_sdp(True)
        print(f"[*] Strict determinism & SDPA acceleration enforced (Seed: {args.seed})")

    input_dir = os.path.abspath(args.input_dir)
    output_dir = os.path.abspath(args.output_dir)
    log_file = os.path.abspath(args.log)
    
    os.makedirs(output_dir, exist_ok=True)
    if os.path.dirname(log_file):
        os.makedirs(os.path.dirname(log_file), exist_ok=True)

    # 1. Prepare CSV Log Header (Replaced Spatial_Tolerance_mm with Decimated_Faces)
    file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0
    if not file_exists:
        with open(log_file, mode='a', newline='') as f:
            csv.writer(f).writerow([
                "Image_Name", "Seed", "Duration_Sec", "Output_File", "Steps", 
                "Guidance_Scale", "Octree_Resolution", "Num_Chunks", 
                "Decimated_Faces", "Reference_STL"
            ])

    # 2. Load and Align Reference GT Footprint (OBB Anchor)
    print(f"[*] Loading reference ground truth mesh from: {args.reference_stl}")
    ref_mesh = trimesh.load(args.reference_stl)
    _, gt_extents_2d = trimesh.bounds.oriented_bounds_2D(ref_mesh.vertices[:, :2])
    target_xy_extent = float(np.mean(gt_extents_2d))
    print(f"    -> True Ground Truth Footprint (Mean OBB): {target_xy_extent:.2f}mm")

    # 3. Load Pipeline into VRAM ONCE in bfloat16
    print("\n[*] Booting Hunyuan3D Pipeline into VRAM (bfloat16 precision)...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(
        "tencent/Hunyuan3D-2.1", 
        torch_dtype=torch.bfloat16
    )
    shape_pipeline.to("cuda")
    print("    -> Pipeline successfully loaded and resident in VRAM.\n")

    # 4. Iterate over images in memory
    png_files = sorted([f for f in os.listdir(input_dir) if f.lower().endswith(".png")])
    print(f"[*] Found {len(png_files)} images. Starting persistent in-memory batch processing...\n")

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
                guidance_scale=args.guidance_scale,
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

            # ── A. Footprint Scale Correction (Mean OBB Anchor) ──
            loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
            _, final_extents_2d = trimesh.bounds.oriented_bounds_2D(loaded_mesh.vertices[:, :2])
            final_xy_extent = float(np.mean(final_extents_2d))
            
            if final_xy_extent > 0:
                loaded_mesh.apply_scale(target_xy_extent / final_xy_extent)
            
            loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid

            # ── B. Spatial-Bounding Decimation (Open3D Voxel Clustering) ──
            native_faces = len(loaded_mesh.faces)
            try:
                o3d_mesh = o3d.geometry.TriangleMesh()
                o3d_mesh.vertices = o3d.utility.Vector3dVector(loaded_mesh.vertices)
                o3d_mesh.triangles = o3d.utility.Vector3iVector(loaded_mesh.faces)

                o3d_mesh = o3d_mesh.simplify_vertex_clustering(
                    voxel_size=args.spatial_tolerance,
                    contraction=o3d.geometry.SimplificationContraction.Average
                )

                loaded_mesh = trimesh.Trimesh(
                    vertices=np.asarray(o3d_mesh.vertices),
                    faces=np.asarray(o3d_mesh.triangles)
                )
                decimated_faces = len(loaded_mesh.faces)
                print(f"    -> Native Faces: {native_faces} | Decimated Faces: {decimated_faces} (Tolerance: {args.spatial_tolerance}mm)")
            except Exception as e_decimate:
                decimated_faces = native_faces
                print(f"    -> [Warning] Open3D decimation failed ({e_decimate}). Exporting raw mesh ({decimated_faces} faces).")

            # ── C. Export and Log ──
            loaded_mesh.export(output_path)
            duration = round(time.time() - start_time, 2)
            print(f"    -> Success: Exported in {duration}s\n")

            with open(log_file, mode='a', newline='') as f:
                csv.writer(f).writerow([
                    filename, seed, duration, output_path, args.steps, 
                    args.guidance_scale, args.octree_resolution, args.num_chunks, 
                    decimated_faces, args.reference_stl
                ])

        except Exception as e:
            duration = round(time.time() - start_time, 2)
            print(f"    -> FAILED after {duration}s: {e}\n")

        finally:
            if 'mesh' in locals(): del mesh
            if 'loaded_mesh' in locals(): del loaded_mesh
            if 'o3d_mesh' in locals(): del o3d_mesh
            if 'input_image' in locals(): del input_image
            torch.cuda.empty_cache()
            gc.collect()

    print(f"[*] Batch complete. Log saved to {log_file}")

if __name__ == "__main__":
    main()