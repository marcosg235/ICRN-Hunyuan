import argparse
import os
import sys
import trimesh
import numpy as np

def parse_args():
    parser = argparse.ArgumentParser(
        description="Normalize ground truth STL coordinate axes and export visual verification render with labeled axes."
    )
    parser.add_argument("--input_stl", type=str, default="STLs/Empire_25.stl", help="Path to raw ground truth STL")
    parser.add_argument("--output_stl", type=str, default="STLs/Empire_25_Normalized.stl", help="Path for normalized output STL")
    parser.add_argument("--output_png", type=str, default="verification_render.png", help="Path for output validation image")
    return parser.parse_args()

def normalize_ground_truth(input_stl_path, output_stl_path, output_png_path):
    # Resolve absolute path to prevent file loading errors
    abs_input_path = os.path.abspath(input_stl_path)
    if not os.path.exists(abs_input_path):
        raise FileNotFoundError(f"Could not locate STL file at: {abs_input_path}")
        
    print(f"Loading ground truth STL: {abs_input_path}")
    mesh = trimesh.load(abs_input_path)
    
    # 1. Isolate and align the true flat base to the Z-axis
    z_min = mesh.vertices[:, 2].min()
    z_max = mesh.vertices[:, 2].max()
    threshold = z_min + (z_max - z_min) * 0.05
    
    bottom_faces = [i for i, face in enumerate(mesh.faces) if np.all(mesh.vertices[face, 2] <= threshold)]
    
    if len(bottom_faces) > 0:
        avg_normal = np.mean(mesh.face_normals[bottom_faces], axis=0)
        avg_normal /= np.linalg.norm(avg_normal)
    else:
        avg_normal = np.array([0.0, 0.0, 1.0])
        
    # Rotate base normal to align with [0, 0, 1]
    target_z = np.array([0.0, 0.0, 1.0])
    v = np.cross(avg_normal, target_z)
    c = np.dot(avg_normal, target_z)
    
    if np.abs(c + 1.0) < 1e-7:
        rot_matrix = np.diag([-1.0, -1.0, 1.0])
    elif np.abs(1.0 - c) < 1e-7:
        rot_matrix = np.eye(3)
    else:
        s = np.linalg.norm(v)
        kmat = np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])
        rot_matrix = np.eye(3) + kmat + (kmat.dot(kmat)) * ((1 - c) / (s ** 2))
        
    transform = np.eye(4)
    transform[:3, :3] = rot_matrix
    mesh.apply_transform(transform)

    # 2. Align X and Y axes using primary facade normals (Yaw alignment)
    face_normals = mesh.face_normals
    horizontal_mask = np.abs(face_normals[:, 2]) < 0.3  # Walls are perpendicular to Z
    wall_normals = face_normals[horizontal_mask]
    
    if len(wall_normals) > 0:
        xy_cov = np.cov(wall_normals[:, :2], rowvar=False)
        evals, evecs = np.linalg.eigh(xy_cov)
        dominant_dir = evecs[:, np.argmax(evals)]
        angle = np.arctan2(dominant_dir[1], dominant_dir[0])
        yaw_rot = trimesh.transformations.rotation_matrix(-angle, [0, 0, 1])
        mesh.apply_transform(yaw_rot)

    # 3. Translate base center to absolute origin [0, 0, 0]
    mesh.apply_translation([0, 0, -mesh.bounds[0][2]])
    
    # Ensure output directories exist if subfolders are specified
    if os.path.dirname(output_stl_path):
        os.makedirs(os.path.dirname(os.path.abspath(output_stl_path)), exist_ok=True)
    if os.path.dirname(output_png_path):
        os.makedirs(os.path.dirname(os.path.abspath(output_png_path)), exist_ok=True)

    # Export normalized master GT model
    mesh.export(output_stl_path)
    print(f"Normalized Ground Truth STL saved to: {output_stl_path}")
    print(f"Normalized Dimensions (X, Y, Z): {mesh.bounding_box.extents}")

    # 4. Generate Visual Verification Render using Matplotlib (Headless Safe)
    print(f"Rendering verification image to: {output_png_path}")
    import matplotlib.pyplot as plt
    from mpl_toolkits.mplot3d.art3d import Poly3DCollection

    fig = plt.figure(figsize=(10, 8))
    ax = fig.add_subplot(projection='3d')

    # Subsample faces if mesh is too dense for fast plotting
    faces = mesh.faces
    if len(faces) > 5000:
        faces = faces[::len(faces)//5000]

    mesh_collection = Poly3DCollection(mesh.vertices[faces], alpha=0.7, edgecolor='k', linewidth=0.1)
    mesh_collection.set_facecolor('lightblue')
    ax.add_collection3d(mesh_collection)

    # Set axes limits based on bounding box
    extents = mesh.bounding_box.extents
    max_range = max(extents) / 2.0
    mid_x, mid_y, mid_z = mesh.centroid

    ax.set_xlim(mid_x - max_range, mid_x + max_range)
    ax.set_ylim(mid_y - max_range, mid_y + max_range)
    ax.set_zlim(0, max(extents) * 1.2)

    # Label coordinate axes explicitly (RGB equivalent: X=Red, Y=Green, Z=Blue)
    ax.set_xlabel('X Axis (Width)', color='r', fontweight='bold')
    ax.set_ylabel('Y Axis (Depth)', color='g', fontweight='bold')
    ax.set_zlabel('Z Axis (Height)', color='b', fontweight='bold')
    
    ax.set_title("Normalized Ground Truth Verification", fontsize=14)

    plt.savefig(output_png_path, dpi=300, bbox_inches='tight')
    plt.close(fig)
    print(f"Success! Matplotlib verification render saved: {output_png_path}")

if __name__ == "__main__":
    args = parse_args()
    normalize_ground_truth(args.input_stl, args.output_stl, args.output_png)