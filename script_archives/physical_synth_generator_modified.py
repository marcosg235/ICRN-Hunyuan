#!/usr/bin/env python3
"""Render STL models with bright architectural clay shading, robust planar capping,
anti-washout roof tonality, and non-destructive root directory output.
"""

from __future__ import annotations

import argparse
import math
import multiprocessing as mp
import os
import re
import time
from pathlib import Path
from typing import List, Tuple

import cv2
import numpy as np
import trimesh

# ── defaults ────────────────────────────────────────────────────────────────
DEFAULT_ROOT = Path("/home/hkabir2/hand_reconstruction")
DEFAULT_INPUT_DIR = DEFAULT_ROOT / "Mano_STLs" / "unzipped" / "stls"
DEFAULT_OUTPUT_DIR = DEFAULT_ROOT / "synthetic_output"

MODEL_NUMBER_START = 1
MODEL_NUMBER_END = 999_999

DEFAULT_FOV = 82.0    
ORTHOGRAPHIC = False   
SUPERSAMPLE = 2  


def as_np(value) -> np.ndarray:
    return np.asarray(value, dtype=np.float32)


def normalize_rows(values: np.ndarray) -> np.ndarray:
    norm = np.linalg.norm(values, axis=-1, keepdims=True)
    return values / np.maximum(norm, 1e-8)


def clamp01(values: np.ndarray) -> np.ndarray:
    return np.clip(values, 0.0, 1.0)


def get_unique_output_path(target_path: Path) -> Path:
    if not target_path.exists():
        return target_path

    parent = target_path.parent
    stem = target_path.stem
    suffix = target_path.suffix

    counter = 1
    while True:
        candidate = parent / f"{stem}_{counter}{suffix}"
        if not candidate.exists():
            return candidate
        counter += 1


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
    return loaded


def robust_slice_and_cap(mesh: trimesh.Trimesh, slice_z: float) -> Tuple[trimesh.Trimesh, np.ndarray]:
    """Slices mesh at Z = slice_z and creates a solid cap across open boundary sections.
    Returns the concatenated mesh and a boolean mask indicating cap faces.
    """
    sliced = trimesh.intersections.slice_mesh_plane(
        mesh=mesh,
        plane_normal=[0, 0, -1],
        plane_origin=[0, 0, slice_z]
    )
    
    n_sliced_faces = len(sliced.faces)
    
    section = mesh.section(plane_origin=[0, 0, slice_z], plane_normal=[0, 0, 1])
    if section is None:
        return sliced, np.zeros(n_sliced_faces, dtype=bool)

    try:
        planar_paths, to_3d = section.to_planar()
        polygons = planar_paths.polygons_full
        
        cap_faces = []
        cap_verts_3d = []
        v_offset = 0

        for poly in polygons:
            v_2d, f_2d = trimesh.creation.triangulate_polygon(poly, engine="earcut")
            if len(v_2d) == 0 or len(f_2d) == 0:
                continue
            
            v_3d = trimesh.transformations.transform_points(
                np.column_stack([v_2d, np.zeros(len(v_2d))]), to_3d
            )
            v_3d[:, 2] = slice_z
            
            cap_verts_3d.append(v_3d)
            cap_faces.append(f_2d + v_offset)
            v_offset += len(v_3d)

        if cap_verts_3d:
            all_cap_verts = np.vstack(cap_verts_3d)
            all_cap_faces = np.vstack(cap_faces)
            cap_mesh = trimesh.Trimesh(vertices=all_cap_verts, faces=all_cap_faces, process=False)
            
            if np.mean(cap_mesh.face_normals[:, 2]) < 0:
                cap_mesh.invert()
                
            n_cap_faces = len(cap_mesh.faces)
            combined = trimesh.util.concatenate([sliced, cap_mesh])
            
            is_cap = np.zeros(len(combined.faces), dtype=bool)
            is_cap[n_sliced_faces:n_sliced_faces + n_cap_faces] = True
            return combined, is_cap
            
    except Exception as e:
        print(f"Cap triangulation warning: {e}. Falling back to open shell.")
        
    return sliced, np.zeros(n_sliced_faces, dtype=bool)


def process_mesh(
    mesh: trimesh.Trimesh, 
    align_front: bool = True, 
    partition: float = 1.0, 
    partition_mm: float | None = None
) -> Tuple[trimesh.Trimesh, float, float, np.ndarray]:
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

    full_scale = float(np.linalg.norm(vertices, axis=1).max())
    mesh_z_max = vertices[:, 2].max()
    
    slice_height = None
    if partition_mm is not None:
        if partition_mm < mesh_z_max:
            slice_height = partition_mm
    elif partition < 1.0:
        slice_height = partition * mesh_z_max

    current_layer_height = slice_height if slice_height is not None else mesh_z_max
    working_mesh = trimesh.Trimesh(vertices=vertices, faces=faces, process=False)

    if slice_height is not None:
        working_mesh, is_cap = robust_slice_and_cap(working_mesh, slice_height)
    else:
        is_cap = np.zeros(len(working_mesh.faces), dtype=bool)

    scale = full_scale
    working_mesh.vertices /= max(scale, 1e-8)

    return working_mesh, scale, current_layer_height, is_cap


def look_at(eye: np.ndarray, target: np.ndarray, up: np.ndarray | None = None) -> np.ndarray:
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
) -> Tuple[np.ndarray, np.ndarray]:
    ones = np.ones((vertices.shape[0], 1), dtype=np.float32)
    hom = np.concatenate([vertices, ones], axis=1)
    cam = (view @ hom.T).T[:, :3]
    depth = -cam[:, 2]

    if K is not None:
        cam_cv = cam.copy()
        cam_cv[:, 1] *= -1.0
        cam_cv[:, 2] *= -1.0
        screen_cv, _ = cv2.projectPoints(
            cam_cv, np.zeros(3, dtype=np.float32), np.zeros(3, dtype=np.float32), 
            K, dist if dist is not None else np.zeros(5, dtype=np.float32)
        )
        screen = screen_cv.reshape(-1, 2)
    elif orthographic:
        scale_ortho = 0.5 * min(width, height)  
        x = scale_ortho * cam[:, 0] + width * 0.5
        y = scale_ortho * -cam[:, 1] + height * 0.5
        screen = np.stack([x, y], axis=1).astype(np.float32)
    else:
        fov = math.radians(fov_degrees)
        focal = (0.5 * height / math.tan(0.5 * fov)) if fov_axis == "vertical" else (0.5 * width / math.tan(0.5 * fov))
        x = focal * (cam[:, 0] / np.maximum(depth, 1e-8)) + width * 0.5
        y = focal * (-cam[:, 1] / np.maximum(depth, 1e-8)) + height * 0.5
        screen = np.stack([x, y], axis=1).astype(np.float32)

    return screen, depth.astype(np.float32)


def rasterize_flat_shading(
    screen: np.ndarray,
    depth: np.ndarray,
    faces: np.ndarray,
    face_colors: np.ndarray,
    width: int,
    height: int,
) -> np.ndarray:
    zbuf = np.full((height, width), np.inf, dtype=np.float32)
    img = np.ones((height, width), dtype=np.float32)

    face_z = depth[faces].mean(axis=1)
    order = np.argsort(-face_z)

    for idx in order:
        face = faces[idx]
        pts = screen[face]
        zs = depth[face]
        
        if np.any(zs <= 1e-6):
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

        v0, v1, v2 = pts[0], pts[1], pts[2]
        den = (v1[1] - v2[1]) * (v0[0] - v2[0]) + (v2[0] - v1[0]) * (v0[1] - v2[1])
        if abs(den) < 1e-8:
            continue
        
        w0 = ((v1[1] - v2[1]) * (px - v2[0]) + (v2[0] - v1[0]) * (py - v2[1])) / den
        w1 = ((v2[1] - v0[1]) * (px - v2[0]) + (v0[0] - v2[0]) * (py - v2[1])) / den
        w2 = 1.0 - w0 - w1
        
        tri_z = w0 * zs[0] + w1 * zs[1] + w2 * zs[2]
        closer = tri_z < zbuf[py, px]
        if not np.any(closer):
            continue

        py_c = py[closer]
        px_c = px[closer]
        zbuf[py_c, px_c] = tri_z[closer]
        img[py_c, px_c] = face_colors[idx]

    return img


class MeshData:
    def __init__(self, mesh: trimesh.Trimesh, align_front: bool = True, partition: float = 1.0, partition_mm: float | None = None) -> None:
        processed_mesh, self.scale, self.layer_height, self.is_cap = process_mesh(
            mesh, align_front=align_front, partition=partition, partition_mm=partition_mm
        )
        self.mesh = processed_mesh
        self.vertices = as_np(processed_mesh.vertices)
        self.faces = np.asarray(processed_mesh.faces, dtype=np.int32)
        self.face_normals = normalize_rows(as_np(processed_mesh.face_normals))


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
) -> np.ndarray:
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
    
    screen, depth = project_vertices(
        md.vertices, view, width, height, 
        fov_degrees=fov_degrees, fov_axis=fov_axis, K=K_scaled, dist=dist
    )

    # ── Lighting Rig ────────────────────────────────────────────────────────
    r_cam = view[:3, :3].T
    
    # Key light: Elevated 45 deg side-front angle
    key_dir_raw = np.array([[0.55, 0.45, 0.48]], dtype=np.float32)
    key_dir = normalize_rows((r_cam @ normalize_rows(key_dir_raw).T).T)[0]

    # Fill light: Counter-balanced ambient wrap
    fill_dir_raw = np.array([[-0.45, 0.30, 0.40]], dtype=np.float32)
    fill_dir = normalize_rows((r_cam @ normalize_rows(fill_dir_raw).T).T)[0]
    
    n_dot_l_key = np.maximum(md.face_normals @ key_dir, 0.0)
    n_dot_l_fill = np.maximum(md.face_normals @ fill_dir, 0.0)
    
    ambient = 0.42
    shading = ambient + 0.38 * n_dot_l_key + 0.16 * n_dot_l_fill

    # Target the horizontal top cap specifically to prevent whiteout
    base_albedo = np.where(md.is_cap, 0.82, 1.0)
    shading = shading * base_albedo

    # Hard ceiling keeps maximum reflectance at 0.88
    face_colors = np.clip(shading, 0.0, 0.88)

    raster = rasterize_flat_shading(screen, depth, md.faces, face_colors, width, height)

    if SUPERSAMPLE > 1:
        raster = cv2.resize(raster, (out_width, out_height), interpolation=cv2.INTER_AREA)

    return raster


def build_azimuth_grid(az_start: float, az_end: float, az_step: float) -> List[float]:
    if az_step <= 0 or az_start == az_end:
        return [az_start]
    return [float(az) for az in np.arange(az_start, az_end + 1e-6, az_step)]


def render_filename(model_name: str, azimuth: float, r: float, z: float, pitch: float, partition: float, partition_mm: float | None) -> str:
    az_str = f"{int(round(azimuth)):+04d}".replace("+", "")
    part_str = f"{partition_mm:.1f}mm" if partition_mm is not None else f"{int(partition * 100)}"
    return f"{model_name}_{part_str}_r_{r:.2f}_z_{z:.2f}_pitch_{pitch:.2f}_azim_{az_str}.png"


MODEL_NUMBER_PATTERN = re.compile(r"model_(\d+)$")
MODEL_PREFIX_PATTERN = re.compile(r"^model_(\d+)_")


def parse_model_number(path: Path) -> int | None:
    match = MODEL_NUMBER_PATTERN.match(path.stem)
    return int(match.group(1)) if match else None


def count_outputs_per_model(out_dir: Path) -> dict[int, int]:
    counts: dict[int, int] = {}
    try:
        for entry in os.scandir(out_dir):
            match = MODEL_PREFIX_PATTERN.match(entry.name)
            if match:
                n = int(match.group(1))
                counts[n] = counts.get(n, 0) + 1
    except FileNotFoundError:
        pass
    return counts


def resolve_stl_paths(input_dir: Path, explicit: str | None, model_start: int, model_end: int) -> List[Path]:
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
        raise SystemExit(f"No model_<N>.stl files in [{model_start}, {model_end}] found in {input_dir}.")

    numbered.sort(key=lambda item: item[0])
    return [path for _, path in numbered]


_WORKER_MD: MeshData | None = None
_WORKER_OUTPUT_DIR: Path | None = None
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
    md: MeshData, output_dir: Path, model_name: str, width: int, height: int,
    camera_r: float, camera_z_clearance: float, camera_pitch: float, 
    fov: float, fov_axis: str, K: np.ndarray | None, dist: np.ndarray | None,
    partition: float, partition_mm: float | None
) -> None:
    global _WORKER_MD, _WORKER_OUTPUT_DIR, _WORKER_MODEL_NAME, _WORKER_WH
    global _WORKER_CAMERA_R, _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, _WORKER_FOV, _WORKER_FOV_AXIS
    global _WORKER_K, _WORKER_DIST, _WORKER_PARTITION, _WORKER_PARTITION_MM
    _WORKER_MD = md
    _WORKER_OUTPUT_DIR = output_dir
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
    img = render_single_view(
        _WORKER_MD, width, height, azimuth, _WORKER_CAMERA_R, 
        _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, _WORKER_FOV, 
        _WORKER_FOV_AXIS, _WORKER_K, _WORKER_DIST
    )
    fname = render_filename(
        _WORKER_MODEL_NAME, azimuth, _WORKER_CAMERA_R, 
        _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, 
        _WORKER_PARTITION, _WORKER_PARTITION_MM
    )
    target = get_unique_output_path(_WORKER_OUTPUT_DIR / fname)
    gray = np.clip(img * 255.0, 0, 255).astype(np.uint8)
    cv2.imwrite(str(target), gray)
    return azimuth


def render_model(
    stl_path: Path, output_dir: Path, azimuths: List[float], width: int, height: int,
    workers: int, align_front: bool, camera_r: float, camera_z_clearance: float,
    camera_pitch: float, fov: float, fov_axis: str, K: np.ndarray | None, dist: np.ndarray | None,
    partition: float, partition_mm: float | None
) -> None:
    model_name = stl_path.stem
    print(f"Loading and processing {stl_path.name} …")
    mesh = load_mesh(stl_path)
    md = MeshData(mesh, align_front=align_front, partition=partition, partition_mm=partition_mm)
    
    norm_r = camera_r / md.scale
    absolute_z_mm = md.layer_height + camera_z_clearance
    norm_z = absolute_z_mm / md.scale

    print(
        f"  {len(md.vertices):,} vertices, {len(md.faces):,} faces, "
        f"scale {md.scale:.4f} | Layer Height: {md.layer_height:.1f}mm | Physical (mm): r={camera_r}, absolute_z={absolute_z_mm:.1f}"
    )

    total = len(azimuths)
    t0 = time.time()
    ctx = mp.get_context("spawn")
    with ctx.Pool(
        processes=workers,
        initializer=_init_worker,
        initargs=(md, output_dir, model_name, width, height, norm_r, camera_z_clearance, camera_pitch, fov, fov_axis, K, dist, partition, partition_mm),
    ) as pool:
        for i, az in enumerate(pool.imap_unordered(_render_and_save_view, azimuths, chunksize=4)):
            if (i + 1) % 50 == 0 or (i + 1) == total:
                elapsed = time.time() - t0
                rate = (i + 1) / elapsed
                eta = (total - i - 1) / max(rate, 1e-8)
                print(f"  [{i + 1:>{len(str(total))}}/{total}] az={az:+7.1f}  {rate:.1f} views/s  ETA {eta / 60:.1f} min")

    elapsed = time.time() - t0
    print(f"  Done – {total} views rendered in {elapsed / 60:.1f} min")


def main() -> None:
    parser = argparse.ArgumentParser(description="Clean architectural STL rendering with bright clay tones.")
    parser.add_argument("--input-stl", help="Process only this one STL.")
    parser.add_argument("--input-dir", default=str(DEFAULT_INPUT_DIR))
    parser.add_argument("--output-dir", default=str(DEFAULT_OUTPUT_DIR))
    parser.add_argument("--model-start", type=int, default=MODEL_NUMBER_START)
    parser.add_argument("--model-end", type=int, default=MODEL_NUMBER_END)
    parser.add_argument("--partition", type=float, default=1.0)
    parser.add_argument("--partition-mm", type=float, default=None)
    parser.add_argument("--k_matrix", type=str, default=None)
    parser.add_argument("--dist_coeff", type=str, default=None)
    parser.add_argument("--width", type=int, default=1080)
    parser.add_argument("--height", type=int, default=1920)
    parser.add_argument("--fov", type=float, default=DEFAULT_FOV)
    parser.add_argument("--fov-axis", choices=["vertical", "horizontal"], default="vertical")
    parser.add_argument("--no-align-front", action="store_true")
    parser.add_argument("--camera-r", type=float, default=167.0)
    parser.add_argument("--camera-z", type=float, default=25.0)
    parser.add_argument("--camera-pitch", type=float, default=37.25)
    parser.add_argument("--az-start", type=float, default=0.0)
    parser.add_argument("--az-end", type=float, default=355.0)
    parser.add_argument("--az-step", type=float, default=15.0)
    parser.add_argument("--workers", type=int, default=os.cpu_count() or 1)
    parser.add_argument("--skip-if-complete", action="store_true")
    args = parser.parse_args()

    input_dir = Path(args.input_dir).expanduser().resolve()
    output_dir = Path(args.output_dir).expanduser().resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    stl_paths = resolve_stl_paths(input_dir, args.input_stl, args.model_start, args.model_end)
    
    K, dist = None, None
    if args.k_matrix and args.dist_coeff:
        def load_calib(path):
            return np.load(path) if path.endswith('.npy') else np.loadtxt(path)
        K = load_calib(args.k_matrix).astype(np.float32)
        dist = load_calib(args.dist_coeff).astype(np.float32)

    azimuths = build_azimuth_grid(args.az_start, args.az_end, args.az_step)
    workers = max(1, min(args.workers, len(azimuths)))

    if args.skip_if_complete:
        expected = len(azimuths)
        counts = count_outputs_per_model(output_dir)
        complete = {n for n, k in counts.items() if k >= expected}
        stl_paths = [p for p in stl_paths if parse_model_number(p) not in complete]

    t_all = time.time()
    for i, stl_path in enumerate(stl_paths, start=1):
        print(f"\n[model {i}/{len(stl_paths)}] {stl_path.name}")
        render_model(
            stl_path, output_dir, azimuths, args.width, args.height, workers,
            align_front=not args.no_align_front, camera_r=args.camera_r,
            camera_z_clearance=args.camera_z, camera_pitch=args.camera_pitch,
            fov=args.fov, fov_axis=args.fov_axis, K=K, dist=dist,
            partition=args.partition, partition_mm=args.partition_mm
        )

    print(f"\nCompleted in {(time.time() - t_all) / 60:.1f} min -> {output_dir}")


if __name__ == "__main__":
    main()