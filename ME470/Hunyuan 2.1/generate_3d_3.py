import argparse
import sys
import torch
from PIL import Image
import trimesh

# Add Hunyuan3D 2.1 paths if running from repo root
sys.path.insert(0, './hy3dshape')

from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline


def parse_args():
    parser = argparse.ArgumentParser(
        description="Generate a 3D STL mesh from a single image using Hunyuan3D 2.1 with flexible face targeting and scale correction."
    )
    
    # Input / Output Arguments
    parser.add_argument(
        "-i", "--image_path", 
        type=str, 
        required=True, 
        help="Path to the input image file (e.g., test_images/HO_1.png)"
    )
    parser.add_argument(
        "-o", "--output_stl", 
        type=str, 
        default="final_model.stl", 
        help="Output path for the generated STL file (default: final_model.stl)"
    )
    parser.add_argument(
        "--model_name", 
        type=str, 
        default="tencent/Hunyuan3D-2.1", 
        help="HuggingFace repository ID or local checkpoint path"
    )

    # Generation Parameters
    parser.add_argument(
        "--seed", 
        type=int, 
        default=1234, 
        help="Random seed for generation (default: 1234)"
    )
    parser.add_argument(
        "--steps", 
        type=int, 
        default=30, 
        help="Number of inference steps (default: 30)"
    )
    parser.add_argument(
        "--guidance_scale", 
        type=float, 
        default=7.5, 
        help="Classifier-free guidance scale (default: 7.5)"
    )
    parser.add_argument(
        "--octree_resolution", 
        type=int, 
        default=256, 
        help="Grid resolution (e.g., 128 to 512; higher = more detail) (default: 256)"
    )
    parser.add_argument(
        "--num_chunks", 
        type=int, 
        default=15000, 
        help="Number of chunks for marching cubes layout (default: 15000)"
    )

    # Post-processing Arguments
    parser.add_argument(
        "--target_faces", 
        type=int, 
        default=10000, 
        help="Target polygon face count for simplification (default: 10000)"
    )
    parser.add_argument(
        "--reference_stl",
        type=str,
        default="STLs/Empire_25.stl",
        help="Path to ground truth reference STL for scale anchoring"
    )
    parser.add_argument(
        "--show", 
        action="store_true", 
        help="Open a 3D interactive viewer window after generation"
    )

    return parser.parse_args()


def main():
    args = parse_args()

    # 1. Load Reference Ground Truth Mesh to determine target height
    target_height_mm = 50.0  # Default fallback
    print(f"Loading reference ground truth mesh from: {args.reference_stl}")
    try:
        ref_mesh = trimesh.load(args.reference_stl)
        target_height_mm = ref_mesh.bounding_box.extents[2]
        print(f"Reference Ground Truth Height (Z-axis): {target_height_mm:.4f} mm")
    except Exception as e:
        print(f"Warning: Could not load reference STL height ({e}). Using default height: {target_height_mm} mm")

    # 2. Load input image
    print(f"Loading image from: {args.image_path}")
    input_image = Image.open(args.image_path).convert("RGB")

    # 3. Load Pipeline
    print(f"Initializing pipeline with model: {args.model_name}...")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(args.model_name)
    shape_pipeline.to("cuda")

    # 4. Generate 3D Mesh
    print(
        f"Generating 3D mesh (Steps: {args.steps}, Seed: {args.seed}, "
        f"Octree: {args.octree_resolution}, Chunks: {args.num_chunks})..."
    )
    mesh = shape_pipeline(
        image=input_image,
        num_inference_steps=args.steps,
        guidance_scale=args.guidance_scale,
        seed=args.seed,
        octree_resolution=args.octree_resolution,
        num_chunks=args.num_chunks
    )[0]

    # 5. Post-processing and Export
    temp_obj = "temp_output.obj"
    mesh.export(temp_obj)

    loaded_mesh = trimesh.load(temp_obj)
    current_faces = len(loaded_mesh.faces)
    current_vertices = len(loaded_mesh.vertices)
    print(f"Raw Generated Mesh -> Vertices: {current_vertices}, Faces: {current_faces}")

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

    # ── Automatic Physical Scale Correction ──
    raw_bounds = loaded_mesh.bounding_box.extents
    raw_height = raw_bounds[2]  # Z-axis height
    
    if raw_height > 0:
        scale_factor = target_height_mm / raw_height
        print(f"Scaling raw mesh height ({raw_height:.3f} mm) to match target ({target_height_mm:.3f} mm) [Factor: {scale_factor:.4f}]")
        loaded_mesh.apply_scale(scale_factor)

    loaded_mesh.export(args.output_stl)
    print(f"Success! Scaled and optimized STL file exported: {args.output_stl} (Final Vertices: {len(loaded_mesh.vertices)}, Final Faces: {len(loaded_mesh.faces)})")

    # 6. Optional interactive viewer window
    if args.show:
        try:
            loaded_mesh.show()
        except Exception as e:
            print(f"\n[Warning] Could not open GUI viewer: {e}")


if __name__ == "__main__":
    main()