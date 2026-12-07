import sys
import os
import time
import torch
import random
from PIL import Image
import trimesh
import numpy as np
from pathlib import Path

# Inject explicit absolute path for Hunyuan3D pipeline
sys.path.insert(0, '/home/marcosg2/ME470/Hunyuan 2.1/hy3dshape')
from hy3dshape.pipelines import Hunyuan3DDiTFlowMatchingPipeline

def main():
    input_dir = Path("physical_captures") # Folder where your camera drops new images
    output_dir = Path("output_stls")
    processed_dir = Path("processed_images") # Move images here after processing so they aren't rerun
    
    input_dir.mkdir(parents=True, exist_ok=True)
    output_dir.mkdir(parents=True, exist_ok=True)
    processed_dir.mkdir(parents=True, exist_ok=True)

    # Reference Ground Truth for Footprint Scaling
    reference_stl = os.path.abspath("gt_stls/Empire_100_no_spire.stl")
    print(f"[*] Loading reference ground truth mesh from: {reference_stl}")
    ref_mesh = trimesh.load(reference_stl)
    ref_z_height = float(ref_mesh.bounding_box.extents[2])
    _, gt_extents_2d = trimesh.bounds.oriented_bounds_2D(ref_mesh.vertices[:, :2])
    target_xy_extent = float(np.mean(gt_extents_2d))
    gt_aspect_ratio = ref_z_height / max(target_xy_extent, 1e-8)

    # 1. BOOT PIPELINE ONCE INTO VRAM
    print("\n[*] Booting Hunyuan3D Pipeline into VRAM (bfloat16 precision)... Once and for all.")
    shape_pipeline = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained(
        "tencent/Hunyuan3D-2.1", 
        torch_dtype=torch.bfloat16
    )
    shape_pipeline.to("cuda")
    print("    -> Pipeline loaded and locked in VRAM. Entering live inspection loop...\n")

    # 2. Continuous Watcher Loop
    try:
        while True:
            # Find any new PNG or JPG images in the input directory
            image_files = [f for f in input_dir.iterdir() if f.suffix.lower() in {".png", ".jpg", ".jpeg"}]
            
            if not image_files:
                time.sleep(2.0) # Check every 2 seconds if no new image is found
                continue

            for img_path in image_files:
                print(f"--- [Live Detection] Processing new capture: {img_path.name} ---")
                start_time = time.time()
                output_path = output_dir / f"{img_path.stem}_recon.stl"
                seed = random.randint(1, 9999999)

                try:
                    input_image = Image.open(img_path).convert("RGB")
                    
                    # Neural Generation using the resident model
                    mesh = shape_pipeline(
                        image=input_image,
                        num_inference_steps=35,
                        guidance_scale=9.0,
                        seed=seed,
                        octree_resolution=280,
                        num_chunks=100000
                    )[0]

                    # Cast directly to Trimesh in RAM
                    loaded_mesh = trimesh.Trimesh(vertices=mesh.vertices, faces=mesh.faces, process=True)

                    # Component Isolation
                    components = loaded_mesh.split(only_watertight=False)
                    if len(components) > 0:
                        loaded_mesh = max(components, key=lambda m: len(m.faces))

                    # YZ Swap
                    loaded_mesh.vertices[:, [1, 2]] = loaded_mesh.vertices[:, [2, 1]]

                    # Footprint Scaling
                    native_faces = len(loaded_mesh.faces)
                    raw_z_height = float(loaded_mesh.bounding_box.extents[2])
                    _, raw_extents_2d = trimesh.bounds.oriented_bounds_2D(loaded_mesh.vertices[:, :2])
                    raw_xy_mean = float(np.mean(raw_extents_2d))
                    raw_aspect_ratio = raw_z_height / max(raw_xy_mean, 1e-8)
                    
                    partition_percentage = min(1.0, max(0.01, raw_aspect_ratio / gt_aspect_ratio))
                    calculated_target_faces = int(len(ref_mesh.faces) * partition_percentage * 2.15)
                    if calculated_target_faces < 10000:
                        calculated_target_faces = 10000

                    # Decimate
                    if native_faces > calculated_target_faces:
                        import fast_simplification
                        reduction = 1.0 - (calculated_target_faces / native_faces)
                        v_opt, f_opt = fast_simplification.simplify(
                            loaded_mesh.vertices, loaded_mesh.faces, target_reduction=reduction
                        )
                        loaded_mesh = trimesh.Trimesh(vertices=v_opt, faces=f_opt)

                    # Scale to match reference footprint
                    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid
                    _, final_extents_2d = trimesh.bounds.oriented_bounds_2D(loaded_mesh.vertices[:, :2])
                    final_xy_extent = float(np.mean(final_extents_2d))
                    if final_xy_extent > 0:
                        loaded_mesh.apply_scale(target_xy_extent / final_xy_extent)
                    loaded_mesh.vertices -= loaded_mesh.bounding_box.centroid

                    # Export STL
                    loaded_mesh.export(output_path)
                    duration = round(time.time() - start_time, 2)
                    print(f"    -> Success: Reconstructed and exported in {duration}s\n")

                    # Move processed image out of the watched folder so it isn't processed twice
                    img_path.rename(processed_dir / img_path.name)

                except Exception as e:
                    print(f"    -> FAILED processing {img_path.name}: {e}\n")

                finally:
                    if 'mesh' in locals(): del mesh
                    if 'loaded_mesh' in locals(): del loaded_mesh
                    if 'input_image' in locals(): del input_image
                    torch.cuda.empty_cache()

    except KeyboardInterrupt:
        print("\n[*] Live inspection loop terminated by user.")

if __name__ == "__main__":
    main()