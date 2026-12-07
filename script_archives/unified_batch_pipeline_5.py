# unified_batch_pipeline_6.py
import argparse
import sys
import os
import re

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

def extract_layer_number(filename: str):
    """
    Attempts to parse layer number from filename patterns such as:
    - name_layer_150.png / .jpg
    - name_L150.png / .jpg
    - layer150.png / .jpg
    - 0150.png / .jpg (pure numerical prefix/suffix)
    """
    patterns = [
        r'(?:layer[_\-\s]?|l[_\-\s]?)([0-9]+)',
        r'_([0-9]{2,5})\.(?:png|jpg|jpeg)$',
        r'^([0-9]{2,5})_'
    ]
    for pattern in patterns:
        match = re.search(pattern, filename, re.IGNORECASE)
        if match:
            return int(match.group(1))
    return None

def compute_physical_height(layer_num: int, layer_height: float = 0.2, first_layer_height: float = 0.2) -> float:
    """Calculates expected cumulative Z height in mm based on layer count."""
    if layer_num <= 0:
        return 0.0
    if layer_num == 1:
        return first_layer_height
    return first_layer_height + (layer_num - 1) * layer_height

def main():
    parser = argparse.ArgumentParser(description="In-Memory Batch 3D Generation Pipeline with Metric Z-Height Anchoring, Multi-Format Image Support, & Isotropic XY Fallback")
    parser.add_argument("-i", "--input_dir", type=str, default="isolated_images", help="Path to input pre-undistorted/isolated PNG/JPG images.")
    parser.add_argument("-o", "--output_dir", type=str, default="recon_stls", help="Path to save output STLs.")
    parser.add_argument("--log", type=str, default="logs/reconstruction_log.csv", help="Name of the CSV log file.")
    parser.add_argument("--reference_stl", type=str, default=os.path.abspath("gt_stls/Empire_100_no_spire.stl"))
    parser.add_argument("--spatial_tolerance", type=float, default=0.2, help="Maximum allowable geometric deviation in mm for Open3D voxel clustering.")
    parser.add_argument("--layer_height", type=float, default=0.2, help="Nominal layer thickness in mm.")
    parser.add_argument("--first_layer_height", type=float, default=0.2, help="Initial layer height in mm.")
    parser.add_argument("--target_layer", type=int, default=None, help="Fallback layer number if not present in filename.")
    parser.add_argument("--scale_mode", type=str, choices=["decoupled_xyz", "isotropic_z", "isotropic_xy"], default="decoupled_xyz",
                        help="decoupled_xyz scales XY via footprint & Z via layer height. isotropic_z scales all axes by Z ratio.")
    parser.add_argument("--seed", type=int, default=1234)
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

    # 1. Prepare CSV Log Header
    file_exists = os.path.exists(log_file) and os.path.getsize(log_file) > 0
    if not file_exists:
        with open(log_file, mode='a', newline='') as f:
            csv.writer(f).writerow([
                "Image_Name", "Seed", "Duration_Sec", "Layer_Num", "Calculated_Height_mm", 
                "Output_File", "Steps", "Guidance_Scale", "Octree_Resolution", 
                "Num_Chunks", "Decimated_Faces", "Reference_STL"
            ])

    # 2. Load Reference Ground Truth Footprint
    print(f"[*] Loading reference ground truth mesh from: {args.reference_stl}")
    ref_mesh = trimesh.load(args.reference_stl)
    _, gt_extents_2d = trimesh.bounds.oriented_bounds_2D(ref_mesh.vertices[:, :2])
    target_xy_extent = float(np.mean(gt_extents_2d))
    print(f"    -> True GT Base Footprint (Mean OBB): {target_xy_extent:.2f} mm")

    # 3. Load Pipeline into VRAM
    print("\n[*] Booting Hunyuan3D Pipeline into VRAM (bfloat16 precision)...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(
        "tencent/Hunyuan3D-2.1", 
        torch_dtype=torch.bfloat16
    )
    shape_pipeline.to("cuda")
    print("    -> Pipeline successfully loaded and resident in VRAM.\n")

    # 4. Iterate Over Images (Support PNG, JPG, JPEG)
    image_files = sorted([f for f in os.listdir(input_dir) if f.lower().endswith((".png", ".jpg", ".jpeg"))])
    print(f"[*] Found {len(image_files)} images (PNG/JPG). Starting batch processing...\n")

    for idx, filename in enumerate(image_files, 1):
        img_path = os.path.join(input_dir, filename)
        
        # Automatically map output filename to input stem + _recon.stl
        file_stem = Path(filename).stem
        output_path = os.path.join(output_dir, f"{file_stem}_recon.stl")
        
        seed = args.seed if args.seed is not None else random.randint(1, 9999999)
        
        # Determine Layer & Metric Target Height
        layer_num = extract_layer_number(filename)
        if layer_num is None:
            layer_num = args.target_layer

        has_layer = layer_num is not None
        if has_layer:
            calc_z_height = compute_physical_height(layer_num, args.layer_height, args.first_layer_height)
        else:
            calc_z_height = 0.0

        print(f"--- [{idx}/{len(image_files)}] Processing: {filename} (Seed: {seed}) ---")
        if has_layer:
            print(f"    -> Detected Layer: {layer_num} | Target Metric Z-Height: {calc_z_height:.2f} mm")
        else:
            print(f"    -> [Notice] No layer number detected. Falling back to Isotropic XY Scaling.")
        
        start_time = time.time()

        try:
            # Load pre-undistorted and cropped image directly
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

            # Center at coordinate origin
            loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid

            # ── A. Dimension Scaling (Footprint & Layer Height) ──
            _, raw_extents_2d = trimesh.bounds.oriented_bounds_2D(loaded_mesh.vertices[:, :2])
            raw_xy_extent = float(np.mean(raw_extents_2d))
            raw_z_extent = float(loaded_mesh.extents[2])

            if raw_xy_extent > 0 and raw_z_extent > 0:
                if has_layer:
                    if args.scale_mode == "decoupled_xyz":
                        scale_xy = target_xy_extent / raw_xy_extent
                        scale_z = calc_z_height / raw_z_extent
                        transform_matrix = np.diag([scale_xy, scale_xy, scale_z, 1.0])
                        loaded_mesh.apply_transform(transform_matrix)
                        print(f"    -> Applied Decoupled Scaling: Scale_XY={scale_xy:.4f}, Scale_Z={scale_z:.4f}")

                    elif args.scale_mode == "isotropic_z":
                        scale_iso = calc_z_height / raw_z_extent
                        loaded_mesh.apply_scale(scale_iso)
                        print(f"    -> Applied Isotropic Z Scaling: Scale={scale_iso:.4f}")

                    elif args.scale_mode == "isotropic_xy":
                        scale_iso = target_xy_extent / raw_xy_extent
                        loaded_mesh.apply_scale(scale_iso)
                        print(f"    -> Applied Isotropic XY Scaling: Scale={scale_iso:.4f}")
                else:
                    scale_iso = target_xy_extent / raw_xy_extent
                    loaded_mesh.apply_scale(scale_iso)
                    print(f"    -> Applied Fallback Isotropic XY Scaling: Scale={scale_iso:.4f}")

            # Re-center onto bed plane (Z base at Z=0)
            loaded_mesh.vertices[:, 0] -= loaded_mesh.bounding_box.centroid[0]
            loaded_mesh.vertices[:, 1] -= loaded_mesh.bounding_box.centroid[1]
            loaded_mesh.vertices[:, 2] -= loaded_mesh.bounds[0, 2]

            # ── B. Spatial-Bounding Decimation ──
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
                print(f"    -> Faces: Native={native_faces} | Decimated={decimated_faces} (Tol: {args.spatial_tolerance}mm)")
            except Exception as e_decimate:
                decimated_faces = native_faces
                print(f"    -> [Warning] Decimation fallback ({e_decimate}). Faces: {decimated_faces}")

            # ── C. Export and Log ──
            loaded_mesh.export(output_path)
            duration = round(time.time() - start_time, 2)
            print(f"    -> Success: Exported to {output_path} in {duration}s\n")

            log_layer = layer_num if layer_num is not None else "N/A"
            log_height = round(calc_z_height, 3) if has_layer else "N/A"

            with open(log_file, mode='a', newline='') as f:
                csv.writer(f).writerow([
                    filename, seed, duration, log_layer, log_height,
                    output_path, args.steps, args.guidance_scale, args.octree_resolution, 
                    args.num_chunks, decimated_faces, args.reference_stl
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