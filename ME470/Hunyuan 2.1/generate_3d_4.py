import argparse
import sys
import torch
from PIL import Image
import trimesh
import numpy as np

# Add Hunyuan3D 2.1 paths if running from repo root
sys.path.insert(0, './hy3dshape')

from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline


def parse_args():
    parser = argparse.ArgumentParser(
        description="Generate a 3D STL mesh from a single image using Hunyuan3D 2.1 with robust upright alignment, footprint scaling, and optional visualization."
    )
    
    # Input / Output Arguments
    parser.add_argument(
        "-i", "--image_path", 
        type=str, 
        required=True, 
        help="Path to the input image file"
    )
    parser.add_argument(
        "-o", "--output_stl", 
        type=str, 
        default="final_model_footprint_scaled.stl", 
        help="Output path for the generated STL file"
    )
    parser.add_argument(
        "--model_name", 
        type=str, 
        default="tencent/Hunyuan3D-2.1", 
        help="HuggingFace repository ID or local checkpoint path"
    )

    # Generation Parameters
    parser.add_argument("--seed", type=int, default=1234)
    parser.add_argument("--steps", type=int, default=30)
    parser.add_argument("--guidance_scale", type=float, default=7.5)
    parser.add_argument("--octree_resolution", type=int, default=256)
    parser.add_argument("--num_chunks", type=int, default=75000)

    # Post-processing Arguments
    parser.add_argument(
        "--target_faces", 
        type=int, 
        default=10000, 
        help="Target polygon face count for simplification"
    )
    parser.add_argument(
        "--reference_stl",
        type=str,
        default="test_files/Empire_100.stl",
        help="Path to ground truth reference STL for OBB footprint anchoring"
    )
    parser.add_argument(
        "--swap_yz",
        action="store_true",
        help="Force swap Y and Z axes to correct orientation"
    )
    parser.add_argument(
        "--save_viz",
        action="store_true",
        help="Save side-by-side alignment verification PNG figure"
    )
    parser.add_argument(
        "--show", 
        action="store_true", 
        help="Open a 3D interactive viewer window after generation"
    )

    return parser.parse_args()


def align_reference_upright(mesh):
    """Forces a tall architectural reference mesh to be perfectly vertical and upright."""
    to_origin, extents = trimesh.bounds.oriented_bounds(mesh)
    mesh.apply_transform(to_origin)
    
    current_extents = mesh.bounding_box.extents
    max_axis = np.argmax(current_extents)
    
    if max_axis == 0:
        mesh.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2, [0, 1, 0]))
    elif max_axis == 1:
        mesh.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2, [1, 0, 0]))
        
    if mesh.centroid[2] > mesh.bounding_box.centroid[2]:
        mesh.apply_transform(trimesh.transformations.rotation_matrix(np.pi, [1, 0, 0]))
        
    mesh.vertices -= mesh.bounding_box.centroid
    return mesh


def main():
    args = parse_args()

    # 1. Load and rigidly align Reference Ground Truth Mesh
    target_xy_extent = 50.0  
    print(f"Loading reference ground truth mesh from: {args.reference_stl}")
    try:
        ref_mesh = trimesh.load(args.reference_stl)
        ref_mesh = align_reference_upright(ref_mesh)
        
        ref_bounds = ref_mesh.bounding_box.extents
        target_xy_extent = float(np.mean(ref_bounds[:2]))
        print(f"Reference Ground Truth Upright Base Footprint (XY mean): {target_xy_extent:.4f} mm")
    except Exception as e:
        print(f"Warning: Could not align reference STL footprint ({e}). Using default: {target_xy_extent} mm")

    # 2. Load input image
    print(f"Loading image from: {args.image_path}")
    input_image = Image.open(args.image_path).convert("RGB")

    # 3. Load Pipeline
    print(f"Initializing pipeline with model: {args.model_name}...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(args.model_name)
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

    # 5. Post-processing: Component Isolation, Axis Swap, and Footprint Scaling
    temp_obj = "temp_output.obj"
    mesh.export(temp_obj)
    loaded_mesh = trimesh.load(temp_obj)
    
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

    current_faces = len(loaded_mesh.faces)
    if current_faces > args.target_faces:
        print(f"Simplifying mesh to match target faces: {args.target_faces}...")
        try:
            import fast_simplification
            reduction = 1.0 - (args.target_faces / current_faces)
            v_opt, f_opt = fast_simplification.simplify(
                loaded_mesh.vertices, 
                loaded_mesh.faces, 
                target_reduction=reduction
            )
            loaded_mesh = trimesh.Trimesh(vertices=v_opt, faces=f_opt)
        except Exception as e:
            try:
                loaded_mesh = loaded_mesh.simplify_quadric_decimation(args.target_faces)
            except Exception as e_fallback:
                print(f"Skipping decimation due to error ({e}), exporting raw mesh...")

    # ── XY Footprint Scale Correction ──
    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
    raw_bounds = loaded_mesh.bounding_box.extents
    raw_xy_extent = float(np.mean(raw_bounds[:2]))
    
    if raw_xy_extent > 0:
        scale_factor = target_xy_extent / raw_xy_extent
        print(f"Scaling native mesh footprint ({raw_xy_extent:.3f} mm) to match target ({target_xy_extent:.3f} mm) [Factor: {scale_factor:.4f}]")
        loaded_mesh.apply_scale(scale_factor)

    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
    loaded_mesh.export(args.output_stl)
    print(f"Success! Scaled and optimized STL file exported: {args.output_stl}")

    # 6. Optional Side-by-Side Matplotlib Visualization
    if args.save_viz:
        print("Generating side-by-side comparison figure for alignment check...")
        try:
            import matplotlib.pyplot as plt
            from mpl_toolkits.mplot3d.art3d import Poly3DCollection

            fig = plt.figure(figsize=(14, 7))

            ax1 = fig.add_subplot(121, projection='3d')
            ax1.add_collection3d(Poly3DCollection(ref_mesh.vertices[ref_mesh.faces], alpha=0.5, facecolors='cyan', edgecolors='k', linewidths=0.1))
            ax1.set_title(f"Ground Truth (Forced Upright): {args.reference_stl}")
            
            ax2 = fig.add_subplot(122, projection='3d')
            ax2.add_collection3d(Poly3DCollection(loaded_mesh.vertices[loaded_mesh.faces], alpha=0.5, facecolors='pink', edgecolors='k', linewidths=0.1))
            ax2.set_title(f"Reconstructed (Native Upright): {args.output_stl}")

            max_range = np.ptp(ref_mesh.vertices, axis=0).max() / 2.0
            mid_x, mid_y, mid_z = 0, 0, 0 

            for ax in [ax1, ax2]:
                ax.set_xlim([mid_x - max_range, mid_x + max_range])
                ax.set_ylim([mid_y - max_range, mid_y + max_range])
                ax.set_zlim([mid_z - max_range, mid_z + max_range])
                ax.set_box_aspect([1, 1, 1])
                ax.set_xlabel("X Axis")
                ax.set_ylabel("Y Axis")
                ax.set_zlabel("Z Axis")
                ax.view_init(elev=20, azim=45)

            plt.tight_layout()
            comparison_output = "model_alignment_verification.png"
            plt.savefig(comparison_output, dpi=300)
            print(f"Alignment verification figure saved successfully to: {comparison_output}")
            plt.close()

        except Exception as e:
            print(f"\n[Warning] Could not generate matplotlib side-by-side visualization: {e}")

    # 7. Optional interactive viewer window
    if args.show:
        try:
            loaded_mesh.show()
        except Exception as e:
            print(f"\n[Warning] Could not open GUI viewer: {e}")


if __name__ == "__main__":
    main()