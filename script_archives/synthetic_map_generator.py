#!/usr/bin/env python3
"""Render every STL in a folder from every viewing angle on a sphere and
export geometry-derived passes (normal, depth, grayscale), saving overview 
grids directly in the root output directory.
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

FOV_DEGREES = 35.0    
FRAME_MARGIN = 1.15   
ORTHOGRAPHIC = True   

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


def smooth_normal_map(
    values: np.ndarray, mask: np.ndarray, ksize: int = 5, sigma: float = 1.0
) -> np.ndarray:
    if ksize <= 1:
        return clamp01((values + 1.0) * 0.5)
    kernel = (ksize, ksize)
    masked = values * mask[..., None].astype(np.float32)
    blurred = np.zeros_like(values, dtype=np.float32)
    for ch in range(values.shape[-1]):
        blurred[..., ch] = cv2.GaussianBlur(
            masked[..., ch].astype(np.float32), kernel, sigmaX=sigma, sigmaY=sigma
        )
    blurred = normalize_rows(blurred)
    result = np.zeros_like(values, dtype=np.float32)
    result[mask] = (blurred[mask] + 1.0) * 0.5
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
    d0 = vert_depth[v0]
    d1 = vert_depth[v1]
    in_front = (d0 > eps) & (d1 > eps)

    mid_xy = ((screen[v0] + screen[v1]) * 0.5)
    mid_depth = (d0 + d1) * 0.5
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


def save_rgb(path: Path, image: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    rgb = np.clip(image * 255.0, 0, 255).astype(np.uint8)
    bgr = cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR)
    cv2.imwrite(str(path), bgr)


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


def process_mesh(mesh: trimesh.Trimesh, align_front: bool = True) -> Tuple[trimesh.Trimesh, float]:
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
    
    if len(base_vertices) > 0:
        base_x = base_vertices[:, 0].mean()
        base_y = base_vertices[:, 1].mean()
        base_z = (z_min_current + z_max_current) / 2.0 
        center = np.array([base_x, base_y, base_z], dtype=np.float32)
    else:
        min_bound = vertices.min(axis=0)
        max_bound = vertices.max(axis=0)
        center = (min_bound + max_bound) / 2.0
        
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

    scale = float(np.linalg.norm(vertices, axis=1).max())
    vertices /= max(scale, 1e-8)

    processed = trimesh.Trimesh(vertices=vertices, faces=faces, process=True)
    try:
        processed.update_faces(processed.nondegenerate_faces())
    except AttributeError:
        pass
    processed.remove_unreferenced_vertices()

    return processed, scale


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
    orthographic: bool = ORTHOGRAPHIC,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    ones = np.ones((vertices.shape[0], 1), dtype=np.float32)
    hom = np.concatenate([vertices, ones], axis=1)
    cam = (view @ hom.T).T[:, :3]

    depth = -cam[:, 2]

    if orthographic:
        scale_ortho = 0.5 * min(width, height)  
        x = scale_ortho * cam[:, 0] + width * 0.5
        y = scale_ortho * -cam[:, 1] + height * 0.5
    else:
        fov = math.radians(fov_degrees)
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
    def __init__(self, mesh: trimesh.Trimesh, align_front: bool = True) -> None:
        processed_mesh, self.scale = process_mesh(mesh, align_front=align_front)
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


def required_camera_distance(
    vertices: np.ndarray, direction: np.ndarray, half_fov: float, margin: float
) -> float:
    forward = -direction
    up_hint = np.array([0.0, 0.0, 1.0], dtype=np.float32)
    if abs(float(forward @ up_hint)) > 0.999:
        up_hint = np.array([0.0, 1.0, 0.0], dtype=np.float32)
    right = normalize_rows(np.cross(forward, up_hint)[None, :])[0]
    true_up = np.cross(right, forward)

    cam_x = vertices @ right
    cam_y = vertices @ true_up
    fwd_dot = vertices @ forward

    if ORTHOGRAPHIC:
        return 2.0
    else:
        k = math.tan(half_fov) / margin
        required = np.sqrt(cam_x ** 2 + cam_y ** 2) / k - fwd_dot
        return float(max(required.max(), 1e-4))


def render_single_view(
    md: MeshData,
    width: int,
    height: int,
    azimuth: float,
    elevation: float,
) -> Dict[str, np.ndarray]:
    out_width, out_height = width, height
    width *= SUPERSAMPLE
    height *= SUPERSAMPLE

    az = math.radians(azimuth)
    el = math.radians(elevation)
    direction = np.array(
        [
            math.cos(el) * math.sin(az),
            math.cos(el) * math.cos(az),
            math.sin(el),
        ],
        dtype=np.float32,
    )
    half_fov = math.radians(FOV_DEGREES / 2.0)
    distance = required_camera_distance(md.vertices, direction, half_fov, FRAME_MARGIN)
    eye = direction * distance
    view = look_at(eye, np.zeros(3, dtype=np.float32), up=np.array([0.0, 0.0, 1.0], dtype=np.float32))
    screen, depth, _ = project_vertices(
        md.vertices, view, width, height, fov_degrees=FOV_DEGREES
    )

    cam_normals = normalize_rows((view[:3, :3] @ md.obj_normals.T).T)

    light_cam = normalize_rows(np.array([[0.4, 0.7, 1.0]], dtype=np.float32))[0]
    light_obj = normalize_rows((view[:3, :3].T @ light_cam[:, None]).T)[0]
    lambert = np.maximum(md.obj_normals @ light_obj, 0.0)
    grayscale = np.clip(0.70 + 0.08 * lambert, 0.0, 1.0)

    channels: Dict[str, np.ndarray] = {
        "normal": (cam_normals + 1.0) * 0.5,
        "grayscale": grayscale,
    }

    raster = rasterize(screen, depth, md.faces, channels, width, height)

    depth_raw = raster["depth_raw"]
    depth_mask = raster["silhouette"] > 0.0
    if np.any(depth_mask):
        depth_vis = depth_raw[depth_mask]
        dmin = float(np.percentile(depth_vis, 2.0))
        dmax = float(np.percentile(depth_vis, 98.0))
        if dmax <= dmin + 1e-8:
            dmin, dmax = float(depth_vis.min()), float(depth_vis.max())
        depth_norm = np.zeros_like(depth_raw, dtype=np.float32)
        depth_norm[depth_mask] = (depth_raw[depth_mask] - dmin) / max(
            dmax - dmin, 1e-8
        )
        depth_norm[depth_mask] = 1.0 - clamp01(depth_norm[depth_mask])
    else:
        depth_norm = np.zeros_like(depth_raw)

    mask = raster["silhouette"] > 0.0
    depth_norm = smooth_scalar_map(depth_norm, mask)
    grayscale_out = smooth_scalar_map(raster["grayscale"], mask)
    normal_map = smooth_normal_map(raster["normal"] * 2.0 - 1.0, mask)

    face_front = (md.face_normals @ direction) > 0.0
    silhouette_mask = face_front[md.face_adjacency[:, 0]] != face_front[md.face_adjacency[:, 1]]
    edge_pairs = md.face_adjacency_edges[silhouette_mask | md.crease_mask]
    grayscale_out = draw_feature_edges(grayscale_out, screen, depth, depth_raw, edge_pairs, width, height)

    depth_norm[~mask] = 1.0
    grayscale_out[~mask] = 1.0
    normal_map[~mask] = 1.0

    if SUPERSAMPLE > 1:
        dsize = (out_width, out_height)
        depth_norm = cv2.resize(depth_norm, dsize, interpolation=cv2.INTER_AREA)
        grayscale_out = cv2.resize(grayscale_out, dsize, interpolation=cv2.INTER_AREA)
        normal_map = cv2.resize(normal_map, dsize, interpolation=cv2.INTER_AREA)

    return {
        "normal": normal_map,
        "depth": depth_norm,
        "grayscale": grayscale_out,
    }


def build_angle_grid(
    az_start: float, az_end: float, az_step: float,
    el_start: float, el_end: float, el_step: float,
) -> List[Tuple[float, float]]:
    if az_step <= 0 or az_start == az_end:
        azimuths = np.array([az_start], dtype=np.float32)
    else:
        azimuths = np.arange(az_start, az_end + 1e-6, az_step)

    if el_step <= 0 or el_start == el_end:
        elevations = np.array([el_start], dtype=np.float32)
    else:
        elevations = np.arange(el_start, el_end + 1e-6, el_step)

    grid: List[Tuple[float, float]] = []
    for el in elevations:
        if abs(abs(el) - 90.0) < 1e-6:
            grid.append((0.0, float(el)))
        else:
            for az in azimuths:
                grid.append((float(az), float(el)))
    return grid


def render_filename(model_name: str, pass_name: str, azimuth: float, elevation: float) -> str:
    az_str = f"{int(round(azimuth)):+04d}".replace("+", "")
    el_str = f"{int(round(elevation)):+04d}"
    if not el_str.startswith("-"):
        el_str = el_str.lstrip("+")
    return f"{model_name}_{pass_name}_polar_{el_str}_azim_{az_str}.png"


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


RGB_PASSES = {"normal"}


def save_pass(pass_name: str, path: Path, image: np.ndarray) -> None:
    if pass_name in RGB_PASSES:
        save_rgb(path, image)
    else:
        save_gray(path, image)


def natural_sort_key(s):
    return [int(text) if text.isdigit() else text.lower() for text in re.split(r'(\d+)', s)]


def create_image_grid(
    input_dir: str | Path,
    output_path: str | Path,
    cols=4,
    pad=20,
    bg_color=(255, 255, 255),
    add_labels=True,
    target_thumb_size=(256, 256)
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

    tile_w, tile_h = target_thumb_size if target_thumb_size else (orig_w, orig_h)
    label_height = 24 if add_labels else 0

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
            if target_thumb_size and img.size != (tile_w, tile_h):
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


def _init_worker(md: MeshData, pass_dirs: Dict[str, Path], model_name: str, width: int, height: int) -> None:
    global _WORKER_MD, _WORKER_PASS_DIRS, _WORKER_MODEL_NAME, _WORKER_WH
    _WORKER_MD = md
    _WORKER_PASS_DIRS = pass_dirs
    _WORKER_MODEL_NAME = model_name
    _WORKER_WH = (width, height)


def _render_and_save_view(angle: Tuple[float, float]) -> Tuple[float, float]:
    az, el = angle
    width, height = _WORKER_WH
    outputs = render_single_view(_WORKER_MD, width, height, az, el)
    for name in PASS_NAMES:
        fname = render_filename(_WORKER_MODEL_NAME, name, az, el)
        save_pass(name, _WORKER_PASS_DIRS[name] / fname, outputs[name])
    return angle


def render_model(stl_path: Path, output_dir: Path, pass_dirs: Dict[str, Path], grid: List[Tuple[float, float]],
                  width: int, height: int, workers: int, align_front: bool) -> None:
    model_name = stl_path.stem
    print(f"Loading and grounding {stl_path.name} …")
    mesh = load_mesh(stl_path)
    md = MeshData(mesh, align_front=align_front)
    print(
        f"  {len(md.vertices):,} vertices, {len(md.faces):,} faces, "
        f"scale {md.scale:.4f}"
    )

    total = len(grid)
    t0 = time.time()
    ctx = mp.get_context("spawn")
    with ctx.Pool(
        processes=workers,
        initializer=_init_worker,
        initargs=(md, pass_dirs, model_name, width, height),
    ) as pool:
        for i, (az, el) in enumerate(
            pool.imap_unordered(_render_and_save_view, grid, chunksize=4)
        ):
            if (i + 1) % 50 == 0 or (i + 1) == total:
                elapsed = time.time() - t0
                rate = (i + 1) / elapsed
                eta = (total - i - 1) / max(rate, 1e-8)
                print(
                    f"  [{i + 1:>{len(str(total))}}/{total}]  "
                    f"az={az:+7.1f}  el={el:+6.1f}  "
                    f"{rate:.1f} views/s  ETA {eta / 60:.1f} min"
                )

    elapsed = time.time() - t0
    print(
        f"  Done – {total} views x {len(PASS_NAMES)} passes "
        f"= {total * len(PASS_NAMES):,} images in {elapsed / 60:.1f} min"
    )

    # Generate overview grids in the root output_dir instead of subfolders
    print("  Generating overview grids in root output directory...")
    for name in PASS_NAMES:
        overview_path = output_dir / f"{model_name}_{name}_overview.png"
        create_image_grid(
            input_dir=pass_dirs[name],
            output_path=overview_path,
            cols=4,
            pad=15,
            target_thumb_size=(256, 256)
        )


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Render every model_<N>.stl with automated bottom grounding, adaptive front alignment, and root overview grids."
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
    parser.add_argument("--width", type=int, default=1024, help="Image width.")
    parser.add_argument("--height", type=int, default=1024, help="Image height.")
    
    parser.add_argument(
        "--no-align-front",
        action="store_true",
        help="Disable automatic front facade alignment based on surface normals.",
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
        "--el-start", type=float, default=0.0, 
        help="Elevation start (degrees)."
    )
    parser.add_argument(
        "--el-end", type=float, default=0.0, help="Elevation end (degrees, inclusive)."
    )
    parser.add_argument(
        "--el-step", type=float, default=0.0,
        help="Elevation step (degrees)."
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
        help="Skip any model whose three passes already have the full set of view images.",
    )
    args = parser.parse_args()

    input_dir = Path(args.input_dir).expanduser().resolve()
    output_dir = Path(args.output_dir).expanduser().resolve()
    stl_paths = resolve_stl_paths(
        input_dir, args.input_stl, args.model_start, args.model_end
    )

    grid = build_angle_grid(
        args.az_start, args.az_end, args.az_step,
        args.el_start, args.el_end, args.el_step,
    )
    workers = max(1, min(args.workers, len(grid)))
    print(
        f"Found {len(stl_paths)} STL file(s) in model range "
        f"[{args.model_start}, {args.model_end}]; {len(grid)} views each; "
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
        expected = len(grid)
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
        render_model(stl_path, output_dir, pass_dirs, grid, args.width, args.height, workers, align_front=not args.no_align_front)

    elapsed_all = time.time() - t_all
    print(f"\nAll done – {len(stl_paths)} model(s) in {elapsed_all / 60:.1f} min")
    print(f"Output root: {output_dir}")


if __name__ == "__main__":
    main()