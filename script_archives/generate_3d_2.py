# generate_3d_2.py
import argparse
import sys
import os
import torch
from PIL import Image
import trimesh
import numpy as np
import open3d as o3d
from pathlib import Path

# Add Hunyuan3D 2.1 paths if running from repo root
sys.path.insert(0, '/home/marcosg2/ME470/Hunyuan 2.1/hy3dshape')

from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline

def parse_args():
    parser = argparse.ArgumentParser(
        description="Generate a 3D STL mesh from a single image using Hunyuan3D 2.1 with robust upright alignment, footprint scaling, and spatial-bounding decimation."
    )
    
    # Input / Output Arguments
    parser.add_argument("-i", "--image_path", type=str, required=True, help="Path to the input image file")
    parser.add_argument("-o", "--output_stl", type=str, default=None, help="Output path for the generated STL file")
    parser.add_argument("--model_name", type=str, default="tencent/Hunyuan3D-2.1", help="HuggingFace repository ID or local checkpoint path")

    # Generation Parameters
    parser.add_argument("--seed", type=int, default=1234)
    parser.add_argument("--steps", type=int, default=30)
    parser.add_argument("--guidance_scale", type=float, default=7.5)
    parser.add_argument("--octree_resolution", type=int, default=256)
    parser.add_argument("--num_chunks", type=int, default=75000)

    # Post-processing Arguments
    parser.add_argument("--spatial_tolerance", type=float, default=0.2, help="Maximum allowable geometric deviation in mm for Open3D voxel clustering")
    parser.add_argument("--reference_stl", type=str, default="test_files/Empire_100.stl", help="Path to ground truth reference STL for scaling")
    parser.add_argument("--swap_yz", action="store_true", help="Force swap Y and Z axes to correct orientation")
    parser.add_argument("--save_viz", action="store_true", help="Save side-by-side alignment verification PNG figure")
    parser.add_argument("--show", action="store_true", help="Open a 3D interactive viewer window after generation")

    return parser.parse_args()

def main():
    args = parse_args()

    if args.output_stl is None:
        input_path = Path(args.image_path)
        output_dir = Path("synth_stls")
        output_dir.mkdir(parents=True, exist_ok=True)
        args.output_stl = str(output_dir / f"{input_path.stem}_recon.stl")
    else:
        out_path = Path(args.output_stl)
        if out_path.parent.name:
            out_path.parent.mkdir(parents=True, exist_ok=True)

    # 1. Load and rigidly align Reference Ground Truth Mesh
    target_xy_extent = 50.0

    print(f"Loading reference ground truth mesh from: {args.reference_stl}")
    try:
        ref_mesh = trimesh.load(args.reference_stl)
        ref_bounds = ref_mesh.bounding_box.extents
        target_xy_extent = float(np.mean(ref_bounds[:2]))
        print(f"Reference Ground Truth Base Footprint (XY mean): {target_xy_extent:.4f} mm")
    except Exception as e:
        print(f"Warning: Could not load or process reference STL ({e}). Using fallback defaults.")

    # 2. Load input image
    print(f"Loading image from: {args.image_path}")
    input_image = Image.open(args.image_path).convert("RGB")

    # 3. Load Pipeline
    print(f"Initializing pipeline with model: {args.model_name}...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.frompretrained(args.model_name)
    shape_pipeline.to("cuda")

    # 4. Generate 3D Mesh
    print(f"Generating 3D mesh (Steps: {args.steps}, Seed: {args.seed})...")
    mesh = shape_pipeline(
        image=input_image,
        num_inference_steps=args.steps,
        guidance_scale=args.guidance_scale,
        seed=args.seed,
        octree_resolution=args.octree_resolution,
        num_chunks=args.num_chunks
    )[0]

    # 5. Post-processing: Component Isolation and Axis Swap
    temp_obj = f"temp_output_{args.seed}.obj"
    mesh.export(temp_obj)
    loaded_mesh = trimesh.load(temp_obj)
    
    if os.path.exists(temp_obj):
        os.remove(temp_obj)
    
    try:
        components = loaded_mesh.split(only_watertight=False)
        if len(components) > 0:
            loaded_mesh = max(components, key=lambda m: len(m.faces))
            print(f"Isolated largest mesh component -> Vertices: {len(loaded_mesh.vertices)}")
    except Exception as e:
        print(f"Warning: Component splitting failed ({e}), using raw loaded mesh.")

    if args.swap_yz:
        print("Applying hardcoded axis swap (Y <-> Z)...")
        loaded_mesh.vertices[:, [1, 2]] = loaded_mesh.vertices[:, [2, 1]]

    # 6. Apply Footprint Scale Correction FIRST
    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
    final_bounds = loaded_mesh.bounding_box.extents
    final_xy_extent = float(np.mean(final_bounds[:2]))
    
    if final_xy_extent > 0:
        scale_factor = target_xy_extent / final_xy_extent
        print(f"Scaling native mesh footprint ({final_xy_extent:.3f} mm) to match target ({target_xy_extent:.3f} mm) [Factor: {scale_factor:.4f}]")
        loaded_mesh.apply_scale(scale_factor)
    
    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid

    # 7. Spatial-Bounding Decimation (Open3D Voxel Clustering)
    native_faces = len(loaded_mesh.faces)
    print(f"\n--- Curvature-Driven Error Thresholding ---")
    print(f"Native Raw Faces: {native_faces}")
    print(f"Applying spatial bounding decimation with tolerance: {args.spatial_tolerance} mm")

    try:
        # Convert Trimesh to Open3D
        o3d_mesh = o3d.geometry.TriangleMesh()
        o3d_mesh.vertices = o3d.utility.Vector3dVector(loaded_mesh.vertices)
        o3d_mesh.triangles = o3d.utility.Vector3iVector(loaded_mesh.faces)

        # Apply voxel clustering decimation
        o3d_mesh = o3d_mesh.simplify_vertex_clustering(
            voxel_size=args.spatial_tolerance,
            contraction=o3d.geometry.SimplificationContraction.Average
        )

        # Convert back to Trimesh for export
        loaded_mesh = trimesh.Trimesh(
            vertices=np.asarray(o3d_mesh.vertices),
            faces=np.asarray(o3d_mesh.triangles)
        )
        final_faces = len(loaded_mesh.faces)
        print(f"Final Faces: {final_faces}\n")
    except Exception as e:
        final_faces = native_faces
        print(f"Skipping decimation due to Open3D error ({e}), exporting raw mesh...")
        print(f"Final Faces: {final_faces}\n")

    loaded_mesh.export(args.output_stl)
    print(f"Success! Scaled and optimized STL file exported: {args.output_stl}")

if __name__ == "__main__":
    main()