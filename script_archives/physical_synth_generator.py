#!/usr/bin/env python3
"""Render every STL in a folder or single STL from fixed physical camera parameters 
(r, z, pitch, fov) and rotating azimuth angles, saving overview grids directly 
in the root output directory.
"""

from __future__ import annotations

import argparse
import math
import multiprocessing as mp
import os
import re
import shutil
import time
from pathlib import Path
from typing import Dict, List, Tuple

import cv2
import numpy as np
import trimesh
from PIL import Image, ImageDraw, ImageFont


# ── defaults ────────────────────────────────────────────────────────────────
DEFAULT_ROOT = Path("/home/hkabir2/hand_reconstruction")
DEFAULT_INPUT_DIR = DEFAULT_ROOT / "Mano_STLs" / "unzipped" / "stls"
DEFAULT_OUTPUT_DIR = DEFAULT_ROOT / "synthetic_output"

MODEL_NUMBER_START = 1
MODEL_NUMBER_END = 999_999

DEFAULT_FOV = 82.0    
ORTHOGRAPHIC = False   

PASS_NAMES = [
    "grayscale"
]

EDGE_GRAY = 0.08          
EDGE_THICKNESS = 1        
CREASE_ANGLE_DEG = 25.0   
SUPERSAMPLE = 2  


def as_np(value) -> np.ndarray:
    return np.asarray(value, dtype=np.float32)


def normalize_rows(values: np.ndarray) -> np.ndarray:
    norm = np.linalg.norm(values, axis=-1, keepdims=True)
    return values / np.maximum(norm, 1e-8)


def clamp01(values: np.ndarray) -> np.ndarray:
    return np.clip(values, 0.0, 1.0)


# ── post-process smoothing ─────────────────────────────────────────────────
def smooth_scalar_map(
    values: np.ndarray, mask: np.ndarray, ksize: int = 5, sigma: float = 1.0
) -> np.ndarray:
    if ksize <= 1:
        return clamp01(values)
    kernel = (ksize, ksize)
    blurred = cv2.GaussianBlur(
        values.astype(np.float32), kernel, sigmaX=sigma, sigmaY=sigma
    )
    result = values.copy().astype(np.float32)
    result[mask] = blurred[mask]
    result[~mask] = 0.0
    return clamp01(result)


def draw_feature_edges(
    gray: np.ndarray,
    screen: np.ndarray,
    vert_depth: np.ndarray,
    surface_depth: np.ndarray,
    edge_pairs: np.ndarray,
    width: int,
    height: int,
) -> np.ndarray:
    if edge_pairs.shape[0] == 0:
        return gray

    out = gray.copy()
    color = float(EDGE_GRAY)
    eps = 1e-4

    v0 = edge_pairs[:, 0]
    v1 = edge_pairs[:, 1]
    in_front = (vert_depth[v0] > eps) & (vert_depth[v1] > eps)

    mid_xy = ((screen[v0] + screen[v1]) * 0.5)
    mid_depth = (vert_depth[v0] + vert_depth[v1]) * 0.5
    mx = np.clip(np.round(mid_xy[:, 0]).astype(np.int32), 0, width - 1)
    my = np.clip(np.round(mid_xy[:, 1]).astype(np.int32), 0, height - 1)
    surf_at_mid = surface_depth[my, mx]
    visible = in_front & (surf_at_mid > 0) & (mid_depth <= surf_at_mid * 1.01 + eps)

    p0 = screen[v0]
    p1 = screen[v1]
    for i in np.nonzero(visible)[0]:
        pt0 = (int(round(p0[i, 0])), int(round(p0[i, 1])))
        pt1 = (int(round(p1[i, 0])), int(round(p1[i, 1])))
        cv2.line(out, pt0, pt1, color, thickness=EDGE_THICKNESS, lineType=cv2.LINE_AA)

    return out


def save_gray(path: Path, image: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    gray = np.clip(image * 255.0, 0, 255).astype(np.uint8)
    cv2.imwrite(str(path), gray)


def load_mesh(path: Path) -> trimesh.Trimesh:
    loaded = trimesh.load(path, force="mesh")
    if isinstance(loaded, trimesh.Scene):
        meshes = [g for g in loaded.geometry.values() if len(g.faces) > 0]
        if not meshes:
            raise ValueError(f"No geometry found in {path}")
        loaded = trimesh.util.concatenate(meshes)
    if not isinstance(loaded, trimesh.Trimesh):
        raise TypeError(f"Unsupported mesh type: {type(loaded)!r}")
    if loaded.faces.size == 0:
        raise ValueError(f"Empty mesh: {path}")
    if not loaded.is_watertight:
        loaded = loaded.copy()
        try:
            loaded.update_faces(loaded.nondegenerate_faces())
            loaded.update_faces(loaded.unique_faces())
        except AttributeError:
            loaded.remove_degenerate_faces()
            loaded.remove_duplicate_faces()
        loaded.remove_infinite_values()
        loaded.remove_unreferenced_vertices()
        if loaded.faces.size == 0:
            raise ValueError(f"Mesh became empty after cleanup: {path}")
    return loaded


def process_mesh(
    mesh: trimesh.Trimesh, 
    align_front: bool = True, 
    partition: float = 1.0, 
    partition_mm: float | None = None
) -> Tuple[trimesh.Trimesh, float, float]:
    vertices = as_np(mesh.vertices)
    faces = np.asarray(mesh.faces, dtype=np.int32)

    min_bound = vertices.min(axis=0)
    max_bound = vertices.max(axis=0)
    center = (min_bound + max_bound) / 2.0
    vertices -= center

    z_min = vertices[:, 2].min()
    z_max = vertices[:, 2].max()
    
    lower_slice = vertices[vertices[:, 2] < z_min + 0.15 * (z_max - z_min)]
    upper_slice = vertices[vertices[:, 2] > z_max - 0.15 * (z_max - z_min)]
    
    lower_area = float(np.ptp(lower_slice[:, 0]) * np.ptp(lower_slice[:, 1])) if len(lower_slice) > 0 else 0.0
    upper_area = float(np.ptp(upper_slice[:, 0]) * np.ptp(upper_slice[:, 1])) if len(upper_slice) > 0 else 0.0

    if upper_area > lower_area:
        rot_matrix_flip = np.array([
            [1.0, 0.0, 0.0],
            [0.0, -1.0, 0.0],
            [0.0, 0.0, -1.0]
        ], dtype=np.float32)
        vertices = (rot_matrix_flip @ vertices.T).T

    z_min_current = vertices[:, 2].min()
    z_max_current = vertices[:, 2].max()
    base_threshold = z_min_current + 0.05 * (z_max_current - z_min_current)
    base_vertices = vertices[vertices[:, 2] <= base_threshold]
    
    # Ground mesh base directly to Z = 0
    if len(base_vertices) > 0:
        base_x = float(base_vertices[:, 0].mean())
        base_y = float(base_vertices[:, 1].mean())
        base_z = float(z_min_current)
        center = np.array([base_x, base_y, base_z], dtype=np.float32)
    else:
        min_bound = vertices.min(axis=0)
        max_bound = vertices.max(axis=0)
        center = np.array([(min_bound[0] + max_bound[0]) / 2.0,
                           (min_bound[1] + max_bound[1]) / 2.0,
                           min_bound[2]], dtype=np.float32)
        
    vertices -= center

    if align_front:
        temp_mesh = trimesh.Trimesh(vertices=vertices, faces=faces, process=False)
        face_normals = temp_mesh.face_normals
        face_areas = temp_mesh.area_faces

        vertical_mask = np.abs(face_normals[:, 2]) < 0.3
        if np.any(vertical_mask):
            v_normals = face_normals[vertical_mask]
            v_areas = face_areas[vertical_mask]

            angles = np.arctan2(v_normals[:, 1], v_normals[:, 0])
            hist, bin_edges = np.histogram(angles, bins=36, range=(-np.pi, np.pi), weights=v_areas)
            dominant_bin = np.argmax(hist)
            dominant_angle = (bin_edges[dominant_bin] + bin_edges[dominant_bin + 1]) / 2.0

            target_angle = -math.pi / 2.0  
            correction_deg = math.degrees(target_angle - dominant_angle)

            theta = math.radians(correction_deg)
            c, s = math.cos(theta), math.sin(theta)
            rot_matrix_z = np.array([
                [c, -s, 0.0],
                [s,  c, 0.0],
                [0.0, 0.0, 1.0]
            ], dtype=np.float32)
            vertices = (rot_matrix_z @ vertices.T).T

    # Calculate full scale of the 100% full un-sliced mesh
    full_scale = float(np.linalg.norm(vertices, axis=1).max())
    
    # Determine absolute unscaled Z max of the grounded mesh
    mesh_z_max = vertices[:, 2].max()
    
    if mesh_z_max > 250.0:
        print(f"\n⚠️  WARNING: Total model height ({mesh_z_max:.1f} mm) is dangerously close to or exceeds the Bambu P1S max Z-height (256 mm)!")
        
    slice_height = None
    if partition_mm is not None:
        if partition_mm >= mesh_z_max:
            print(f"⚠️  WARNING: Requested partition height ({partition_mm:.1f} mm) exceeds or equals total model height ({mesh_z_max:.1f} mm). Rendering full 100% mesh.")
        else:
            slice_height = partition_mm
    elif partition < 1.0:
        slice_height = partition * mesh_z_max

    current_layer_height = slice_height if slice_height is not None else mesh_z_max

    # Execute 3D mathematical slice: keep printed portion (0 <= Z <= slice_height)
    if slice_height is not None:
        temp_mesh = trimesh.Trimesh(vertices=vertices, faces=faces, process=False)
        temp_mesh = trimesh.intersections.slice_mesh_plane(
            mesh=temp_mesh, 
            plane_normal=[0, 0, -1], 
            plane_origin=[0, 0, slice_height]
        )
        vertices = as_np(temp_mesh.vertices)
        faces = np.asarray(temp_mesh.faces, dtype=np.int32)
        
    scale = full_scale
    vertices /= max(scale, 1e-8)

    processed = trimesh.Trimesh(vertices=vertices, faces=faces, process=True)
    try:
        processed.update_faces(processed.nondegenerate_faces())
    except AttributeError:
        pass
    processed.remove_unreferenced_vertices()

    return processed, scale, current_layer_height


def look_at(
    eye: np.ndarray,
    target: np.ndarray,
    up: np.ndarray | None = None,
) -> np.ndarray:
    eye = as_np(eye)
    target = as_np(target)
    forward = normalize_rows((target - eye)[None, :])[0]

    if up is None:
        up = np.array([0.0, 0.0, 1.0], dtype=np.float32)
    up = normalize_rows(as_np(up)[None, :])[0]
    if abs(float(forward @ up)) > 0.999:
        up = np.array([0.0, 1.0, 0.0], dtype=np.float32)

    right = normalize_rows(np.cross(forward, up)[None, :])[0]
    true_up = np.cross(right, forward)

    view = np.eye(4, dtype=np.float32)
    view[0, :3] = right
    view[1, :3] = true_up
    view[2, :3] = -forward
    view[:3, 3] = -view[:3, :3] @ eye
    return view


def project_vertices(
    vertices: np.ndarray,
    view: np.ndarray,
    width: int,
    height: int,
    fov_degrees: float,
    fov_axis: str = "vertical",
    orthographic: bool = ORTHOGRAPHIC,
    K: np.ndarray | None = None,
    dist: np.ndarray | None = None
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    ones = np.ones((vertices.shape[0], 1), dtype=np.float32)
    hom = np.concatenate([vertices, ones], axis=1)
    cam = (view @ hom.T).T[:, :3]

    depth = -cam[:, 2]

    if K is not None:
        cam_cv = cam.copy()
        cam_cv[:, 1] *= -1.0
        cam_cv[:, 2] *= -1.0
        
        dist_coeffs = dist if dist is not None else np.zeros(5, dtype=np.float32)
        rvec = np.zeros(3, dtype=np.float32)
        tvec = np.zeros(3, dtype=np.float32)
        
        screen_cv, _ = cv2.projectPoints(cam_cv, rvec, tvec, K, dist_coeffs)
        screen = screen_cv.reshape(-1, 2)
        
    elif orthographic:
        scale_ortho = 0.5 * min(width, height)  
        x = scale_ortho * cam[:, 0] + width * 0.5
        y = scale_ortho * -cam[:, 1] + height * 0.5
        screen = np.stack([x, y], axis=1).astype(np.float32)
    else:
        fov = math.radians(fov_degrees)
        if fov_axis == "vertical":
            focal = 0.5 * height / math.tan(0.5 * fov)
        else:
            focal = 0.5 * width / math.tan(0.5 * fov)
        x = focal * (cam[:, 0] / np.maximum(depth, 1e-8)) + width * 0.5
        y = focal * (-cam[:, 1] / np.maximum(depth, 1e-8)) + height * 0.5
        screen = np.stack([x, y], axis=1).astype(np.float32)

    return screen, depth.astype(np.float32), cam.astype(np.float32)


def barycentric_weights(
    triangle: np.ndarray, points: np.ndarray
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    a, b, c = triangle
    v0 = b - a
    v1 = c - a
    v2 = points - a
    den = v0[0] * v1[1] - v1[0] * v0[1]
    if abs(float(den)) < 1e-8:
        empty = np.empty((0,), dtype=np.float32)
        return empty, empty, empty
    inv = 1.0 / den
    w1 = (v2[:, 0] * v1[1] - v1[0] * v2[:, 1]) * inv
    w2 = (v0[0] * v2[:, 1] - v2[:, 0] * v0[1]) * inv
    w0 = 1.0 - w1 - w2
    w0 = np.clip(w0, 0.0, 1.0)
    w1 = np.clip(w1, 0.0, 1.0)
    w2 = np.clip(w2, 0.0, 1.0)
    total = np.maximum(w0 + w1 + w2, 1e-8)
    return (
        (w0 / total).astype(np.float32),
        (w1 / total).astype(np.float32),
        (w2 / total).astype(np.float32),
    )


def rasterize(
    screen: np.ndarray,
    depth: np.ndarray,
    faces: np.ndarray,
    vertex_channels: Dict[str, np.ndarray],
    width: int,
    height: int,
) -> Dict[str, np.ndarray]:
    zbuf = np.full((height, width), np.inf, dtype=np.float32)
    outputs: Dict[str, np.ndarray] = {}
    for name, channel in vertex_channels.items():
        if channel.ndim == 1:
            outputs[name] = np.zeros((height, width), dtype=np.float32)
        else:
            outputs[name] = np.zeros((height, width, channel.shape[1]), dtype=np.float32)
    silhouette = np.zeros((height, width), dtype=np.float32)

    for face in faces:
        pts = screen[face]
        zs = depth[face]
        if not ORTHOGRAPHIC and np.any(zs <= 1e-6):
            continue

        min_xy = np.floor(pts.min(axis=0)).astype(np.int32)
        max_xy = np.ceil(pts.max(axis=0)).astype(np.int32)
        x0 = max(int(min_xy[0]), 0)
        y0 = max(int(min_xy[1]), 0)
        x1 = min(int(max_xy[0]), width - 1)
        y1 = min(int(max_xy[1]), height - 1)
        if x1 < x0 or y1 < y0:
            continue

        poly = np.round(pts - np.array([x0, y0], dtype=np.float32)).astype(np.int32)
        local_mask = np.zeros((y1 - y0 + 1, x1 - x0 + 1), dtype=np.uint8)
        cv2.fillConvexPoly(local_mask, poly, 1)
        ys, xs = np.nonzero(local_mask)
        if xs.size == 0:
            continue

        px = xs + x0
        py = ys + y0
        points = np.stack([px.astype(np.float32), py.astype(np.float32)], axis=1)
        w0, w1, w2 = barycentric_weights(pts, points)
        if w0.size == 0:
            continue

        face_z = w0 * zs[0] + w1 * zs[1] + w2 * zs[2]
        front = face_z < zbuf[py, px]
        if not np.any(front):
            continue

        py = py[front]
        px = px[front]
        w0 = w0[front]
        w1 = w1[front]
        w2 = w2[front]
        face_z = face_z[front]

        zbuf[py, px] = face_z
        silhouette[py, px] = 1.0

        for name, channel in vertex_channels.items():
            values = channel[face]
            if values.ndim == 1:
                interpolated = w0 * values[0] + w1 * values[1] + w2 * values[2]
            else:
                interpolated = (
                    w0[:, None] * values[0]
                    + w1[:, None] * values[1]
                    + w2[:, None] * values[2]
                )
            outputs[name][py, px] = interpolated

    outputs["silhouette"] = silhouette
    outputs["depth_raw"] = np.where(np.isfinite(zbuf), zbuf, 0.0)
    return outputs


class MeshData:
    def __init__(self, mesh: trimesh.Trimesh, align_front: bool = True, partition: float = 1.0, partition_mm: float | None = None) -> None:
        processed_mesh, self.scale, self.layer_height = process_mesh(mesh, align_front=align_front, partition=partition, partition_mm=partition_mm)
        self.mesh = processed_mesh
        self.vertices = as_np(processed_mesh.vertices)
        self.faces = np.asarray(processed_mesh.faces, dtype=np.int32)
        self.radius = float(np.linalg.norm(self.vertices, axis=1).max())
        self.obj_normals = normalize_rows(as_np(processed_mesh.vertex_normals))

        self.face_normals = normalize_rows(as_np(processed_mesh.face_normals))
        self.face_adjacency = np.asarray(processed_mesh.face_adjacency, dtype=np.int64)
        self.face_adjacency_edges = np.asarray(processed_mesh.face_adjacency_edges, dtype=np.int64)
        crease_rad = math.radians(CREASE_ANGLE_DEG)
        self.crease_mask = np.asarray(processed_mesh.face_adjacency_angles) > crease_rad


def render_single_view(
    md: MeshData,
    width: int,
    height: int,
    azimuth: float,
    camera_r: float,
    camera_z_clearance: float,
    camera_pitch: float,
    fov_degrees: float,
    fov_axis: str,
    K: np.ndarray | None = None,
    dist: np.ndarray | None = None
) -> Dict[str, np.ndarray]:
    out_width, out_height = width, height
    
    width *= SUPERSAMPLE
    height *= SUPERSAMPLE
    K_scaled = None
    if K is not None:
        K_scaled = K.copy()
        K_scaled[0, 0] *= SUPERSAMPLE
        K_scaled[1, 1] *= SUPERSAMPLE
        K_scaled[0, 2] *= SUPERSAMPLE
        K_scaled[1, 2] *= SUPERSAMPLE

    az_rad = math.radians(azimuth)
    pitch_rad = math.radians(camera_pitch)
    
    # Absolute Z height = layer height (z_o) + user clearance offset (z_c)
    absolute_z_mm = md.layer_height + camera_z_clearance
    norm_z = absolute_z_mm / md.scale
    
    eye = np.array([
        camera_r * math.sin(az_rad),
        camera_r * math.cos(az_rad),
        norm_z
    ], dtype=np.float32)
    
    forward = np.array([
        -math.cos(pitch_rad) * math.sin(az_rad),
        -math.cos(pitch_rad) * math.cos(az_rad),
        -math.sin(pitch_rad)
    ], dtype=np.float32)
    
    target = eye + forward
    view = look_at(eye, target, up=np.array([0.0, 0.0, 1.0], dtype=np.float32))
    
    screen, depth, _ = project_vertices(
        md.vertices, view, width, height, 
        fov_degrees=fov_degrees, fov_axis=fov_axis, K=K_scaled, dist=dist
    )

    light_cam = normalize_rows(np.array([[0.4, 0.7, 1.0]], dtype=np.float32))[0]
    light_obj = normalize_rows((view[:3, :3].T @ light_cam[:, None]).T)[0]
    lambert = np.maximum(md.obj_normals @ light_obj, 0.0)
    grayscale = np.clip(0.70 + 0.08 * lambert, 0.0, 1.0)

    channels: Dict[str, np.ndarray] = {
        "grayscale": grayscale,
    }

    raster = rasterize(screen, depth, md.faces, channels, width, height)
    depth_raw = raster["depth_raw"]
    mask = raster["silhouette"] > 0.0

    grayscale_out = smooth_scalar_map(raster["grayscale"], mask)

    view_dir = -forward
    face_front = (md.face_normals @ view_dir) > 0.0
    silhouette_mask = face_front[md.face_adjacency[:, 0]] != face_front[md.face_adjacency[:, 1]]
    edge_pairs = md.face_adjacency_edges[silhouette_mask | md.crease_mask]
    grayscale_out = draw_feature_edges(grayscale_out, screen, depth, depth_raw, edge_pairs, width, height)

    grayscale_out[~mask] = 1.0

    if SUPERSAMPLE > 1:
        dsize = (out_width, out_height)
        grayscale_out = cv2.resize(grayscale_out, dsize, interpolation=cv2.INTER_AREA)

    return {
        "grayscale": grayscale_out,
    }


def build_azimuth_grid(
    az_start: float, az_end: float, az_step: float,
) -> List[float]:
    if az_step <= 0 or az_start == az_end:
        return [az_start]
    return [float(az) for az in np.arange(az_start, az_end + 1e-6, az_step)]


def render_filename(model_name: str, pass_name: str, azimuth: float, r: float, z: float, pitch: float, partition: float, partition_mm: float | None) -> str:
    az_str = f"{int(round(azimuth)):+04d}".replace("+", "")
    if partition_mm is not None:
        part_str = f"{partition_mm:.1f}mm"
    else:
        part_str = int(partition * 100)
    return f"{model_name}_{part_str}_{pass_name}_r_{r:.2f}_z_{z:.2f}_pitch_{pitch:.2f}_azim_{az_str}.png"


MODEL_NUMBER_PATTERN = re.compile(r"model_(\d+)$")
MODEL_PREFIX_PATTERN = re.compile(r"^model_(\d+)_")


def parse_model_number(path: Path) -> int | None:
    match = MODEL_NUMBER_PATTERN.match(path.stem)
    return int(match.group(1)) if match else None


def count_outputs_per_model(pass_dir: Path) -> Dict[int, int]:
    counts: Dict[int, int] = {}
    try:
        for entry in os.scandir(pass_dir):
            match = MODEL_PREFIX_PATTERN.match(entry.name)
            if match:
                n = int(match.group(1))
                counts[n] = counts.get(n, 0) + 1
    except FileNotFoundError:
        pass
    return counts


def resolve_stl_paths(
    input_dir: Path,
    explicit: str | None,
    model_start: int,
    model_end: int,
) -> List[Path]:
    if explicit:
        path = Path(explicit).expanduser().resolve()
        if not path.exists():
            raise FileNotFoundError(path)
        return [path]

    numbered: List[Tuple[int, Path]] = []
    for candidate in input_dir.glob("*.stl"):
        number = parse_model_number(candidate)
        if number is None:
            continue
        if model_start <= number <= model_end:
            numbered.append((number, candidate))

    if not numbered:
        raise SystemExit(
            f"No model_<N>.stl files with N in [{model_start}, {model_end}] "
            f"found in {input_dir}."
        )

    numbered.sort(key=lambda item: item[0])
    return [path for _, path in numbered]


def save_pass(pass_name: str, path: Path, image: np.ndarray) -> None:
    save_gray(path, image)


def natural_sort_key(s):
    return [int(text) if text.isdigit() else text.lower() for text in re.split(r'(\d+)', s)]


def create_image_grid(
    input_dir: str | Path,
    output_path: str | Path,
    cols: int = 4,
    pad: int = 25,
    bg_color=(255, 255, 255),
    add_labels: bool = True,
    target_width: int = 380
):
    input_dir = Path(input_dir)
    png_files = sorted(
        [f.name for f in input_dir.glob("*.png")],
        key=natural_sort_key
    )

    if not png_files:
        return

    total_images = len(png_files)
    rows = math.ceil(total_images / cols)

    first_img_path = input_dir / png_files[0]
    with Image.open(first_img_path) as sample:
        orig_w, orig_h = sample.size

    tile_w = target_width
    tile_h = int(round(tile_w * (orig_h / orig_w)))
    label_height = 28 if add_labels else 0

    canvas_w = (cols * tile_w) + ((cols + 1) * pad)
    canvas_h = (rows * (tile_h + label_height)) + ((rows + 1) * pad)

    canvas = Image.new("RGBA", (canvas_w, canvas_h), bg_color)
    draw = ImageDraw.Draw(canvas) if add_labels else None
    font = ImageFont.load_default() if add_labels else None

    for idx, filename in enumerate(png_files):
        r = idx // cols
        c = idx % cols

        x = pad + c * (tile_w + pad)
        y = pad + r * (tile_h + label_height + pad)

        img_path = input_dir / filename
        with Image.open(img_path) as img:
            img = img.convert("RGBA")
            if img.size != (tile_w, tile_h):
                img = img.resize((tile_w, tile_h), Image.Resampling.LANCZOS)
            canvas.paste(img, (x, y), img)

        if add_labels:
            label_text = os.path.splitext(filename)[0]
            draw.text((x + 5, y + tile_h + 4), label_text, fill=(40, 40, 40), font=font)

    Path(output_path).parent.mkdir(parents=True, exist_ok=True)
    canvas.save(output_path, "PNG", optimize=True)
    print(f"  Overview grid saved: {output_path}")


_WORKER_MD: MeshData | None = None
_WORKER_PASS_DIRS: Dict[str, Path] | None = None
_WORKER_MODEL_NAME: str | None = None
_WORKER_WH: Tuple[int, int] | None = None
_WORKER_CAMERA_R: float | None = None
_WORKER_CAMERA_Z_CLEARANCE: float | None = None
_WORKER_CAMERA_PITCH: float | None = None
_WORKER_FOV: float | None = None
_WORKER_FOV_AXIS: str | None = None
_WORKER_K: np.ndarray | None = None
_WORKER_DIST: np.ndarray | None = None
_WORKER_PARTITION: float | None = None
_WORKER_PARTITION_MM: float | None = None


def _init_worker(
    md: MeshData, 
    pass_dirs: Dict[str, Path], 
    model_name: str, 
    width: int, 
    height: int, 
    camera_r: float, 
    camera_z_clearance: float, 
    camera_pitch: float, 
    fov: float,
    fov_axis: str,
    K: np.ndarray | None,
    dist: np.ndarray | None,
    partition: float,
    partition_mm: float | None
) -> None:
    global _WORKER_MD, _WORKER_PASS_DIRS, _WORKER_MODEL_NAME, _WORKER_WH
    global _WORKER_CAMERA_R, _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, _WORKER_FOV, _WORKER_FOV_AXIS
    global _WORKER_K, _WORKER_DIST, _WORKER_PARTITION, _WORKER_PARTITION_MM
    _WORKER_MD = md
    _WORKER_PASS_DIRS = pass_dirs
    _WORKER_MODEL_NAME = model_name
    _WORKER_WH = (width, height)
    _WORKER_CAMERA_R = camera_r
    _WORKER_CAMERA_Z_CLEARANCE = camera_z_clearance
    _WORKER_CAMERA_PITCH = camera_pitch
    _WORKER_FOV = fov
    _WORKER_FOV_AXIS = fov_axis
    _WORKER_K = K
    _WORKER_DIST = dist
    _WORKER_PARTITION = partition
    _WORKER_PARTITION_MM = partition_mm


def _render_and_save_view(azimuth: float) -> float:
    width, height = _WORKER_WH
    camera_r = _WORKER_CAMERA_R
    camera_z_clearance = _WORKER_CAMERA_Z_CLEARANCE
    camera_pitch = _WORKER_CAMERA_PITCH
    fov = _WORKER_FOV
    fov_axis = _WORKER_FOV_AXIS
    
    outputs = render_single_view(
        _WORKER_MD, width, height, azimuth, camera_r, camera_z_clearance, camera_pitch, 
        fov, fov_axis, _WORKER_K, _WORKER_DIST
    )
    for name in PASS_NAMES:
        fname = render_filename(_WORKER_MODEL_NAME, name, azimuth, camera_r, camera_z_clearance, camera_pitch, _WORKER_PARTITION, _WORKER_PARTITION_MM)
        save_pass(name, _WORKER_PASS_DIRS[name] / fname, outputs[name])
    return azimuth


def render_model(
    stl_path: Path, 
    output_dir: Path, 
    pass_dirs: Dict[str, Path], 
    azimuths: List[float],
    width: int, 
    height: int, 
    workers: int, 
    align_front: bool, 
    camera_r: float, 
    camera_z_clearance: float, 
    camera_pitch: float, 
    fov: float,
    fov_axis: str,
    K: np.ndarray | None,
    dist: np.ndarray | None,
    partition: float,
    partition_mm: float | None
) -> None:
    model_name = stl_path.stem
    print(f"Loading and grounding {stl_path.name} …")
    mesh = load_mesh(stl_path)
    md = MeshData(mesh, align_front=align_front, partition=partition, partition_mm=partition_mm)
    
    norm_r = camera_r / md.scale
    absolute_z_mm = md.layer_height + camera_z_clearance
    norm_z = absolute_z_mm / md.scale

    print(
        f"  {len(md.vertices):,} vertices, {len(md.faces):,} faces, "
        f"scale {md.scale:.4f} | Layer Height: {md.layer_height:.1f}mm | Physical (mm): r={camera_r}, absolute_z={absolute_z_mm:.1f} "
        f"-> Normalized: r={norm_r:.4f}, z={norm_z:.4f}"
    )

    total = len(azimuths)
    t0 = time.time()
    ctx = mp.get_context("spawn")
    with ctx.Pool(
        processes=workers,
        initializer=_init_worker,
        initargs=(md, pass_dirs, model_name, width, height, norm_r, camera_z_clearance, camera_pitch, fov, fov_axis, K, dist, partition, partition_mm),
    ) as pool:
        for i, az in enumerate(
            pool.imap_unordered(_render_and_save_view, azimuths, chunksize=4)
        ):
            if (i + 1) % 50 == 0 or (i + 1) == total:
                elapsed = time.time() - t0
                rate = (i + 1) / elapsed
                eta = (total - i - 1) / max(rate, 1e-8)
                print(
                    f"  [{i + 1:>{len(str(total))}}/{total}]  "
                    f"az={az:+7.1f}  "
                    f"{rate:.1f} views/s  ETA {eta / 60:.1f} min"
                )

    elapsed = time.time() - t0
    print(
        f"  Done – {total} views x {len(PASS_NAMES)} passes "
        f"= {total * len(PASS_NAMES):,} images in {elapsed / 60:.1f} min"
    )

    print("  Generating overview grids in root output directory...")
    for name in PASS_NAMES:
        overview_path = output_dir / f"{model_name}_{name}_overview.png"
        create_image_grid(
            input_dir=pass_dirs[name],
            output_path=overview_path,
            cols=4,
            pad=20,
            target_width=380
        )


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Render every model_<N>.stl or single STL from fixed physical camera position (r, z, pitch, fov) and rotating azimuth angles."
    )
    parser.add_argument("--input-stl", help="Process only this one STL, ignoring --input-dir.")
    parser.add_argument(
        "--input-dir",
        default=str(DEFAULT_INPUT_DIR),
        help="Folder containing STL files to batch-process.",
    )
    parser.add_argument(
        "--output-dir",
        default=str(DEFAULT_OUTPUT_DIR),
        help="Root output folder.",
    )
    parser.add_argument(
        "--model-start",
        type=int,
        default=MODEL_NUMBER_START,
        help="Lowest model_<N>.stl number to include (inclusive).",
    )
    parser.add_argument(
        "--model-end",
        type=int,
        default=MODEL_NUMBER_END,
        help="Highest model_<N>.stl number to include (inclusive).",
    )
    
    # --- Partition Arguments ---
    parser.add_argument("--partition", type=float, default=1.0, help="Print progress fraction to slice mesh (0.01 to 1.0)")
    parser.add_argument("--partition-mm", type=float, default=None, help="Specific Z-height to slice the mesh (in mm). Overrides --partition.")
    
    # --- Camera Extrinsics & Optics Arguments ---
    parser.add_argument("--k_matrix", type=str, default=None, help="Path to physical K matrix (.npy or .txt)")
    parser.add_argument("--dist_coeff", type=str, default=None, help="Path to physical distortion coefficients (.npy or .txt)")
    
    parser.add_argument("--width", type=int, default=1080, help="Image width.")
    parser.add_argument("--height", type=int, default=1920, help="Image height.")
    parser.add_argument("--fov", type=float, default=DEFAULT_FOV, help="Camera field of view in degrees.")
    parser.add_argument(
        "--fov-axis",
        choices=["vertical", "horizontal"],
        default="vertical",
        help="Specifies whether --fov represents the vertical or horizontal field of view.",
    )
    
    parser.add_argument(
        "--no-align-front",
        action="store_true",
        help="Disable automatic front facade alignment based on surface normals.",
    )

    parser.add_argument(
        "--camera-r", type=float, default=167.0, help="Fixed camera horizontal radius in mm."
    )
    parser.add_argument(
        "--camera-z", type=float, default=25.0, help="Fixed camera clearance height (z) in mm above the current partition layer."
    )
    parser.add_argument(
        "--camera-pitch", type=float, default=37.25, help="Camera pitch angle in degrees (positive tilts down)."
    )

    parser.add_argument(
        "--az-start", type=float, default=0.0, help="Azimuth start (degrees)."
    )
    parser.add_argument(
        "--az-end", type=float, default=355.0, help="Azimuth end (degrees, inclusive)."
    )
    parser.add_argument(
        "--az-step", type=float, default=15.0,
        help="Azimuth step (degrees)."
    )
    
    parser.add_argument(
        "--workers",
        type=int,
        default=os.cpu_count() or 1,
        help="Number of worker processes.",
    )
    parser.add_argument(
        "--skip-if-complete",
        action="store_true",
        help="Skip any model whose passes already have the full set of view images.",
    )
    args = parser.parse_args()

    input_dir = Path(args.input_dir).expanduser().resolve()
    output_dir = Path(args.output_dir).expanduser().resolve()
    stl_paths = resolve_stl_paths(
        input_dir, args.input_stl, args.model_start, args.model_end
    )
    
    K, dist = None, None
    if args.k_matrix and args.dist_coeff:
        def load_calib_array(path):
            if not os.path.exists(path):
                raise FileNotFoundError(f"Calibration file {path} not found.")
            return np.load(path) if path.endswith('.npy') else np.loadtxt(path)

        K = load_calib_array(args.k_matrix).astype(np.float32)
        dist = load_calib_array(args.dist_coeff).astype(np.float32)
        print(f"Loaded Physical Camera Calibration from:\n  - {args.k_matrix}\n  - {args.dist_coeff}")

    azimuths = build_azimuth_grid(args.az_start, args.az_end, args.az_step)
    workers = max(1, min(args.workers, len(azimuths)))
    print(
        f"Found {len(stl_paths)} STL file(s) in model range "
        f"[{args.model_start}, {args.model_end}]; {len(azimuths)} azimuth views each (r={args.camera_r}, z_clearance={args.camera_z}, pitch={args.camera_pitch}, fov={args.fov} [{args.fov_axis}]); "
        f"{workers} worker process(es)"
    )

    pass_dirs: Dict[str, Path] = {}
    for name in PASS_NAMES:
        d = output_dir / name
        if not args.skip_if_complete and d.exists() and d.is_dir():
            print(f"Clearing prior existing output directory: {d}")
            shutil.rmtree(d)
        d.mkdir(parents=True, exist_ok=True)
        pass_dirs[name] = d

    if args.skip_if_complete:
        expected = len(azimuths)
        complete: set | None = None
        for name in PASS_NAMES:
            counts = count_outputs_per_model(pass_dirs[name])
            done = {n for n, k in counts.items() if k >= expected}
            complete = done if complete is None else (complete & done)
        if complete:
            before = len(stl_paths)
            stl_paths = [
                p for p in stl_paths if parse_model_number(p) not in complete
            ]
            print(
                f"--skip-if-complete: {before - len(stl_paths)} of {before} model(s) "
                f"already complete -- skipped; {len(stl_paths)} to render"
            )

    t_all = time.time()
    for i, stl_path in enumerate(stl_paths, start=1):
        print(f"\n[model {i}/{len(stl_paths)}] {stl_path.name}")
        render_model(
            stl_path, output_dir, pass_dirs, azimuths, 
            args.width, args.height, workers, 
            align_front=not args.no_align_front,
            camera_r=args.camera_r, camera_z_clearance=args.camera_z,
            camera_pitch=args.camera_pitch, fov=args.fov,
            fov_axis=args.fov_axis, K=K, dist=dist,
            partition=args.partition, partition_mm=args.partition_mm
        )

    elapsed_all = time.time() - t_all
    print(f"\nAll done – {len(stl_paths)} model(s) in {elapsed_all / 60:.1f} min")
    print(f"Output root: {output_dir}")


if __name__ == "__main__":
    main()