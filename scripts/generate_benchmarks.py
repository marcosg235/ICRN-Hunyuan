import argparse
import os
import numpy as np
import trimesh


def scale_mesh_at_point(mesh, scale_factors, center):
  """Scales a mesh along [sx, sy, sz] axes centered at an arbitrary 3D coordinate."""
  if np.isscalar(scale_factors):
    s = [scale_factors, scale_factors, scale_factors]
  else:
    s = list(scale_factors)

  T_to_origin = trimesh.transformations.translation_matrix(-center)
  S = np.diag([s[0], s[1], s[2], 1.0])
  T_back = trimesh.transformations.translation_matrix(center)

  mesh.apply_transform(T_back @ S @ T_to_origin)


def create_benchmarks(input_stl, out_dir):
  os.makedirs(out_dir, exist_ok=True)

  print(f"Loading base mesh: {input_stl}")
  base_mesh = trimesh.load(input_stl)
  base_name = os.path.splitext(os.path.basename(input_stl))[0]

  bounds = base_mesh.bounds
  extents = base_mesh.extents
  centroid = base_mesh.centroid

  print(
      f"Model Extents (mm): X={extents[0]:.2f}, Y={extents[1]:.2f},"
      f" Z={extents[2]:.2f}"
  )

  # -------------------------------------------------------------
  # 1. X-Axis +10mm on both sides (+20mm total width)
  # -------------------------------------------------------------
  mesh_x_plus = base_mesh.copy()
  s_x_plus = (extents[0] + 20.0) / extents[0]
  scale_mesh_at_point(mesh_x_plus, [s_x_plus, 1.0, 1.0], centroid)
  p1 = os.path.join(out_dir, f"{base_name}_x_expand_10mm.stl")
  mesh_x_plus.export(p1)
  print(f"Exported: {p1}")

  # -------------------------------------------------------------
  # 2. X-Axis -10mm on both sides (-20mm total width)
  # -------------------------------------------------------------
  mesh_x_minus = base_mesh.copy()
  s_x_minus = (
      (extents[0] - 20.0) / extents[0] if extents[0] > 22.0 else 0.5
  )
  scale_mesh_at_point(mesh_x_minus, [s_x_minus, 1.0, 1.0], centroid)
  p2 = os.path.join(out_dir, f"{base_name}_x_shrink_10mm.stl")
  mesh_x_minus.export(p2)
  print(f"Exported: {p2}")

  # -------------------------------------------------------------
  # 3. Y-Axis +10mm on both sides (+20mm total depth)
  # -------------------------------------------------------------
  mesh_y_plus = base_mesh.copy()
  s_y_plus = (extents[1] + 20.0) / extents[1]
  scale_mesh_at_point(mesh_y_plus, [1.0, s_y_plus, 1.0], centroid)
  p3 = os.path.join(out_dir, f"{base_name}_y_expand_10mm.stl")
  mesh_y_plus.export(p3)
  print(f"Exported: {p3}")

  # -------------------------------------------------------------
  # 4. Y-Axis -10mm on both sides (-20mm total depth)
  # -------------------------------------------------------------
  mesh_y_minus = base_mesh.copy()
  s_y_minus = (
      (extents[1] - 20.0) / extents[1] if extents[1] > 22.0 else 0.5
  )
  scale_mesh_at_point(mesh_y_minus, [1.0, s_y_minus, 1.0], centroid)
  p4 = os.path.join(out_dir, f"{base_name}_y_shrink_10mm.stl")
  mesh_y_minus.export(p4)
  print(f"Exported: {p4}")

  # -------------------------------------------------------------
  # 5. Slice off top 15mm (Flat planar end-cap)
  # -------------------------------------------------------------
  mesh_slice_top = base_mesh.copy()
  cut_z = bounds[1][2] - 15.0
  try:
    mesh_slice_top = mesh_slice_top.slice_plane(
        plane_origin=[0, 0, cut_z], plane_normal=[0, 0, -1], cap=True
    )
  except Exception:
    mesh_slice_top = mesh_slice_top.slice_plane(
        plane_origin=[0, 0, cut_z], plane_normal=[0, 0, -1]
    )
  p5 = os.path.join(out_dir, f"{base_name}_sliced_top_15mm.stl")
  mesh_slice_top.export(p5)
  print(f"Exported: {p5}")

  # -------------------------------------------------------------
  # 6. Camera-Facing Facade Chunk Removal (Front visible cutout)
  # -------------------------------------------------------------
  mesh_chunk = base_mesh.copy()
  y_front_cut = bounds[0][1] + (extents[1] * 0.35)
  z_cut_low = bounds[0][2] + (extents[2] * 0.30)
  z_cut_high = bounds[0][2] + (extents[2] * 0.65)
  x_cut_left = centroid[0] - (extents[0] * 0.25)
  x_cut_right = centroid[0] + (extents[0] * 0.25)

  v = mesh_chunk.vertices
  inside_void = (
      (v[:, 0] >= x_cut_left)
      & (v[:, 0] <= x_cut_right)
      & (v[:, 1] <= y_front_cut)
      & (v[:, 2] >= z_cut_low)
      & (v[:, 2] <= z_cut_high)
  )

  faces_to_keep = ~inside_void[mesh_chunk.faces].any(axis=1)
  mesh_chunk.update_faces(faces_to_keep)
  mesh_chunk.remove_unreferenced_vertices()
  p6 = os.path.join(out_dir, f"{base_name}_missing_visible_chunk.stl")
  mesh_chunk.export(p6)
  print(f"Exported: {p6}")

  # -------------------------------------------------------------
  # 7. Standard 0.99x Isotropic Shrinkage (Reference Baseline)
  # -------------------------------------------------------------
  mesh_shrink = base_mesh.copy()
  scale_mesh_at_point(mesh_shrink, 0.99, centroid)
  p7 = os.path.join(out_dir, f"{base_name}_099_shrink.stl")
  mesh_shrink.export(p7)
  print(f"Exported: {p7}")

  # -------------------------------------------------------------
  # 8. Gaussian Normal Noise (sigma = 0.5mm)
  # -------------------------------------------------------------
  mesh_noise = base_mesh.copy()
  np.random.seed(42)
  noise = np.random.normal(0, 0.5, size=(len(mesh_noise.vertices), 1))
  mesh_noise.vertices += mesh_noise.vertex_normals * noise
  p8 = os.path.join(out_dir, f"{base_name}_gaussian_noise_05mm.stl")
  mesh_noise.export(p8)
  print(f"Exported: {p8}")

  # -------------------------------------------------------------
  # Expectations Reference File
  # -------------------------------------------------------------
  doc_path = os.path.join(out_dir, f"{base_name}_benchmark_expectations.txt")
  doc_content = f"""================================================================================
METROLOGY BENCHMARK EXPECTATION GUIDE
Base STL Reference: {input_stl}
Dimensions (Extents): X={extents[0]:.2f} mm | Y={extents[1]:.2f} mm | Z={extents[2]:.2f} mm
================================================================================

1. {base_name}_x_expand_10mm.stl
   * Defect: X dimension increased by +10 mm on both sides (+20 mm width).
   * Expected Surface DFT: Strongly positive (+Surface DFT).
   * Expected Visualization: Left and right perimeter vertical columns glow deep red.
   * Outlier Masking: Outer edges exceed the +3.0 mm cutoff, activating the magenta
     'Extreme Deviation (>3mm)' label along the lateral silhouettes.

2. {base_name}_x_shrink_10mm.stl
   * Defect: X dimension reduced by -10 mm on both sides (-20 mm width).
   * Expected Surface DFT: Strongly negative (-Surface DFT).
   * Expected Visualization: Deep cyan/blue along the left and right outer boundaries.
   * Volumetric IoU: Drops significantly due to lateral void space.

3. {base_name}_y_expand_10mm.stl
   * Defect: Depth (Y) dimension increased by +10 mm on both front and back faces.
   * Expected Surface DFT: Positive shift (+Surface DFT) across the front facade.
   * Expected Visualization: The entire front facade shifts outward toward the camera.

4. {base_name}_y_shrink_10mm.stl
   * Defect: Depth (Y) dimension reduced by -10 mm on both front and back faces.
   * Expected Surface DFT: Negative shift (-Surface DFT) across the front facade.
   * Expected Visualization: The facade registers inward (cyan/blue).

5. {base_name}_sliced_top_15mm.stl
   * Defect: Top 15 mm of the model sliced cleanly with a flat planar cap.
   * Expected Visualization:
     - Pane 3 (Overlay): Blue ground truth CAD extends 15 mm past the red reconstruction.
     - Pane 4 (Deviation Map): The missing 15 mm top spire isolates into dark slate
       'Missing Surface (>8mm)' points, while the body below remains 0 um (green).
   * Volumetric IoU: Reflects the missing volume of the upper 15 mm section.

6. {base_name}_missing_visible_chunk.stl
   * Defect: Rectangular block cut directly out of the front facade facing the camera.
   * Expected Visualization:
     - The central midsection window turns dark slate 'Missing Surface (>8mm)'.
     - Unaffected outer and bottom walls remain pristine green (~0 um).

7. {base_name}_099_shrink.stl
   * Defect: 1% uniform scale reduction across all axes.
   * Expected Surface DFT: -50 um to -100 um uniform negative drift.
   * Expected MAE: ~150 um to 250 um.
   * Volumetric IoU: High (~0.98 to 0.99) since shape geometry is conserved.

8. {base_name}_gaussian_noise_05mm.stl
   * Defect: Zero-mean normal distribution jitter along vertex normals (sigma = 0.5 mm).
   * Expected Surface DFT: ~0 um (deviations cancel out in the arithmetic mean).
   * Expected MAE: ~200 um to 300 um.
   * Expected Visualization: High-frequency alternating red/blue noise across the mesh.
"""
  with open(doc_path, "w") as f:
    f.write(doc_content)
  print(f"Exported: {doc_path}\nAll benchmarks generated successfully.")


if __name__ == "__main__":
  parser = argparse.ArgumentParser(
      description="Generate comprehensive metrology benchmarks for STL models."
  )
  parser.add_argument(
      "-i",
      "--input",
      type=str,
      required=True,
      help="Path to the input reference STL",
  )
  parser.add_argument(
      "-o",
      "--output",
      type=str,
      default="bench_stls",
      help="Output directory path",
  )
  args = parser.parse_args()

  create_benchmarks(args.input, args.output)