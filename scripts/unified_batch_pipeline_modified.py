#!/usr/bin/env python3
# -*- coding: utf-8 -*-
from __future__ import annotations

import argparse
import csv
import gc
import os
import random
import re
import sys
import time
from pathlib import Path
from typing import Tuple

os.environ['CUBLAS_WORKSPACE_CONFIG'] = ':4096:8'

import torch
from PIL import Image
import trimesh
import numpy as np
import open3d as o3d
from scipy.optimize import minimize_scalar

try:
    import fast_simplification
    HAS_FAST_SIMP = True
except ImportError:
    HAS_FAST_SIMP = False

sys.path.insert(0, '/home/marcosg2/ME470/Hunyuan 2.1/hy3dshape')
from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline


def parse_physical_height(filename: str, layer_height: float = 0.2, first_layer_height: float = 0.2) -> Tuple[int | None, float | None]:
    """Strict parser: Only triggers on explicit mm or layer prefixes."""
    # 1. Metric mm tags (e.g., '_50.0mm_', '100mm')
    match_mm = re.search(r'([0-9]+(?:\.[0-9]+)?)\s*mm', filename, re.IGNORECASE)
    if match_mm:
        height_mm = float(match_mm.group(1))
        approx_layer = int(round(height_mm / max(layer_height, 1e-4)))
        return approx_layer, height_mm

    # 2. Explicit layer prefix ONLY (e.g. 'layer_100', 'L-250')
    match_layer = re.search(r'(?:layer|l)[_\-\s]?([0-9]{1,5})', filename, re.IGNORECASE)
    if match_layer:
        layer_num = int(match_layer.group(1))
        if layer_num <= 0:
            return layer_num, 0.0
        height_mm = first_layer_height + (layer_num - 1) * layer_height
        return layer_num, height_mm

    return None, None


def align_base_to_origin(mesh: trimesh.Trimesh) -> trimesh.Trimesh:
    """Centers XY on base contact footprint and grounds bottom Z to 0."""
    bounds = mesh.bounds
    min_z = bounds[0, 2]
    mesh.vertices[:, 2] -= min_z
    
    z_threshold = 0.05 * (bounds[1, 2] - min_z)
    base_mask = mesh.vertices[:, 2] <= z_threshold
    if np.any(base_mask):
        base_center_xy = np.mean(mesh.vertices[base_mask, :2], axis=0)
        mesh.vertices[:, 0] -= base_center_xy[0]
        mesh.vertices[:, 1] -= base_center_xy[1]
    else:
        centroid = mesh.bounding_box.centroid
        mesh.vertices[:, 0] -= centroid[0]
        mesh.vertices[:, 1] -= centroid[1]
    return mesh


def compute_optimal_scale_mae(ref_samples: np.ndarray, recon_samples: np.ndarray, initial_scale: float = 1.0, num_bins: int = 360) -> float:
    """Refines scale factor by minimizing angular binned Mean Absolute Error (MAE)."""
    def get_radial_profile(samples):
        x, y = samples[:, 0], samples[:, 1]
        r = np.sqrt(x**2 + y**2)
        theta = np.arctan2(y, x)
        bins = np.linspace(-np.pi, np.pi, num_bins + 1)
        bin_indices = np.digitize(theta, bins) - 1
        
        profile = []
        for i in range(num_bins):
            mask = (bin_indices == i)
            if np.any(mask):
                profile.append(np.median(r[mask]))
            else:
                profile.append(0.0)
        return np.array(profile)

    r_gt = get_radial_profile(ref_samples)
    r_recon = get_radial_profile(recon_samples)
    
    valid = (r_gt > 0) & (r_recon > 0)
    if not np.any(valid):
        return initial_scale
        
    r_gt_v = r_gt[valid]
    r_recon_v = r_recon[valid]

    def objective(s):
        return np.mean(np.abs(r_gt_v - s * r_recon_v))

    lower_bound = max(0.05, initial_scale * 0.4)
    upper_bound = initial_scale * 2.5
    
    try:
        result = minimize_scalar(objective, bounds=(lower_bound, upper_bound), method='bounded')
        if result.success:
            return float(result.x)
    except Exception:
        pass
    return initial_scale


def decimate_mesh(mesh: trimesh.Trimesh, reduction_ratio: float = 0.8, min_faces: int = 5000) -> trimesh.Trimesh:
    native_faces = len(mesh.faces)
    if native_faces <= min_faces:
        return mesh

    target_count = max(int(native_faces * reduction_ratio), min_faces)

    if HAS_FAST_SIMP:
        try:
            v_simp, f_simp = fast_simplification.simplify(
                mesh.vertices.astype(np.float32), 
                mesh.faces.astype(np.int32), 
                target_count=target_count
            )
            return trimesh.Trimesh(vertices=v_simp, faces=f_simp, process=True)
        except Exception:
            pass

    o3d_mesh = o3d.geometry.TriangleMesh()
    o3d_mesh.vertices = o3d.utility.Vector3dVector(mesh.vertices)
    o3d_mesh.triangles = o3d.utility.Vector3iVector(mesh.faces)

    o3d_simp = o3d_mesh.simplify_quadric_decimation(target_number_of_triangles=target_count)
    return trimesh.Trimesh(
        vertices=np.asarray(o3d_simp.vertices), 
        faces=np.asarray(o3d_simp.triangles), 
        process=True
    )


def main():
    parser = argparse.ArgumentParser(description="Deterministic Batch 3D Generation with Robust Isotropic Scaling")
    parser.add_argument("-i", "--input_dir", type=str, default="_isolated_images")
    parser.add_argument("-o", "--output_dir", type=str, default="_recon_stls")
    parser.add_argument("--log", type=str, default="_logs/reconstruction_log.csv")
    parser.add_argument("--reference_stl", type=str, default=os.path.abspath("gt_stls/Empire_100_no_spire.stl"))
    parser.add_argument("--face_ratio", type=float, default=0.8)
    parser.add_argument("--layer_height", type=float, default=0.2)
    parser.add_argument("--first_layer_height", type=float, default=0.2)
    parser.add_argument("--target_layer", type=int, default=None)
    parser.add_argument("--seed", type=int, default=1234)
    parser.add_argument("--steps", type=int, default=40)
    parser.add_argument("--guidance_scale", type=float, default=8.0)
    parser.add_argument("--octree_resolution", type=int, default=256)
    parser.add_argument("--num_chunks", type=int, default=150000)
    parser.add_argument("--swap_yz", action="store_true", default=True)
    parser.add_argument("--skip_existing", action="store_true")
    args = parser.parse_args()

    if args.seed is not None:
        os.environ['PYTHONHASHSEED'] = str(args.seed)
        random.seed(args.seed)
        np.random.seed(args.seed)
        torch.manual_seed(args.seed)
        torch.cuda.manual_seed_all(args.seed)
        torch.backends.cudnn.deterministic = True
        torch.backends.cudnn.benchmark = False
        torch.use_deterministic_algorithms(True, warn_only=False)

    input_dir = os.path.abspath(args.input_dir)
    output_dir = os.path.abspath(args.output_dir)
    log_file = os.path.abspath(args.log)
    
    os.makedirs(output_dir, exist_ok=True)
    if os.path.dirname(log_file):
        os.makedirs(os.path.dirname(log_file), exist_ok=True)

    print(f"[*] Loading reference ground truth mesh: {args.reference_stl}")
    ref_mesh = trimesh.load(args.reference_stl)
    
    # FIX: Align and center ground truth mesh so (0,0) is true central axis
    ref_mesh = align_base_to_origin(ref_mesh)
    
    ref_samples, _ = trimesh.sample.sample_surface(ref_mesh, 10000)
    ref_r = np.sqrt(ref_samples[:, 0]**2 + ref_samples[:, 1]**2)
    ref_rms_radial = float(np.sqrt(np.mean(ref_r**2)))
    ref_z_extent = float(ref_mesh.extents[2])
    print(f"    -> Aligned GT Height: {ref_z_extent:.2f} mm | Centered Radial RMS: {ref_rms_radial:.2f} mm\n")

    print("[*] Booting Hunyuan3D Pipeline into VRAM...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(
        "tencent/Hunyuan3D-2.1", 
        torch_dtype=torch.bfloat16
    ).to("cuda")

    image_files = sorted([f for f in os.listdir(input_dir) if f.lower().endswith((".png", ".jpg", ".jpeg"))])

    for idx, filename in enumerate(image_files, 1):
        file_stem = Path(filename).stem
        output_path = os.path.join(output_dir, f"{file_stem}_recon.stl")

        if args.skip_existing and os.path.exists(output_path):
            continue

        img_path = os.path.join(input_dir, filename)
        seed = args.seed if args.seed is not None else random.randint(1, 9999999)
        
        layer_num, calc_z_height = parse_physical_height(filename, args.layer_height, args.first_layer_height)
        if layer_num is None and args.target_layer is not None:
            layer_num = args.target_layer
            calc_z_height = args.first_layer_height + (layer_num - 1) * args.layer_height

        print(f"--- [{idx}/{len(image_files)}] Processing: {filename} ---")
        if calc_z_height is not None:
            print(f"    -> Detected Metric Height: {calc_z_height:.2f} mm (Layer {layer_num})")
        else:
            print("    -> No layer tag detected. Full model scale assumed.")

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

            # Center reconstruction at (0, 0)
            loaded_mesh = align_base_to_origin(loaded_mesh)

            recon_samples, _ = trimesh.sample.sample_surface(loaded_mesh, 10000)
            recon_r = np.sqrt(recon_samples[:, 0]**2 + recon_samples[:, 1]**2)
            recon_rms_radial = float(np.sqrt(np.mean(recon_r**2)))

            if recon_rms_radial > 0:
                # 1. Initial isotropic scale guess from radial RMS
                scale_initial = ref_rms_radial / recon_rms_radial
                
                # 2. Refine uniform scale factor with MAE angular loss
                scale_iso = compute_optimal_scale_mae(ref_samples, recon_samples, initial_scale=scale_initial)
                
                # 3. Apply uniform isotropic scaling across ALL axes to preserve physical aspect ratio
                loaded_mesh.apply_scale(scale_iso)
                print(f"    -> Applied Uniform Scale: {scale_iso:.4f} (RMS Guess: {scale_initial:.4f})")

            # Re-ground after scaling
            loaded_mesh = align_base_to_origin(loaded_mesh)

            # Decimate
            loaded_mesh = decimate_mesh(loaded_mesh, reduction_ratio=args.face_ratio)
            loaded_mesh.export(output_path)
            duration = round(time.time() - start_time, 2)
            print(f"    -> Exported: {output_path} ({duration}s)\n")

        except Exception as e:
            print(f"    -> FAILED: {e}\n")
        finally:
            if 'mesh' in locals(): del mesh
            if 'loaded_mesh' in locals(): del loaded_mesh
            if 'input_image' in locals(): del input_image
            torch.cuda.empty_cache()
            gc.collect()

if __name__ == "__main__":
    main()