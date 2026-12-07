#!/usr/bin/env python3
"""Unified Rendering, AI Isolation, and Camera Extrinsics Pipeline.
Renders STLs at a single fixed azimuth, isolates them, and generates ONE 
strictly paired OpenCV camera extrinsics (.npz) file per script run.
"""

from __future__ import annotations

import os
os.environ["ORT_DISABLE_TELEMETRY"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"
os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["MKL_NUM_THREADS"] = "1"

import argparse
import math
import multiprocessing as mp
import re
import time
import csv
from pathlib import Path
from typing import List, Tuple

import cv2
import numpy as np
import trimesh
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter
from rembg import remove, new_session

# ── defaults ────────────────────────────────────────────────────────────────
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
    sliced = trimesh.intersections.slice_mesh_plane(
        mesh=mesh, plane_normal=[0, 0, -1], plane_origin=[0, 0, slice_z]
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
    mesh: trimesh.Trimesh, align_front: bool = True, partition_mm: float | None = None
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
    vertices: np.ndarray, view: np.ndarray, width: int, height: int,
    fov_degrees: float, fov_axis: str = "vertical", orthographic: bool = ORTHOGRAPHIC,
    K: np.ndarray | None = None, dist: np.ndarray | None = None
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
    screen: np.ndarray, depth: np.ndarray, faces: np.ndarray,
    face_colors: np.ndarray, width: int, height: int,
) -> np.ndarray:
    zbuf = np.full((height, width), np.inf, dtype=np.float32)
    img = np.ones((height, width), dtype=np.float32)

    face_z = depth[faces].mean(axis=1)
    order = np.argsort(-face_z, kind='stable')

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
    def __init__(self, mesh: trimesh.Trimesh, align_front: bool = True, partition_mm: float | None = None) -> None:
        processed_mesh, self.scale, self.layer_height, self.is_cap = process_mesh(
            mesh, align_front=align_front, partition_mm=partition_mm
        )
        self.mesh = processed_mesh
        self.vertices = as_np(processed_mesh.vertices)
        self.faces = np.asarray(processed_mesh.faces, dtype=np.int32)
        self.face_normals = normalize_rows(as_np(processed_mesh.face_normals))


def render_single_view(
    md: MeshData, width: int, height: int, azimuth: float, camera_r: float,
    camera_z_clearance: float, camera_pitch: float, fov_degrees: float,
    fov_axis: str, K: np.ndarray | None = None, dist: np.ndarray | None = None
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

    r_cam = view[:3, :3].T
    
    key_dir_raw = np.array([[0.55, 0.45, 0.48]], dtype=np.float32)
    key_dir = normalize_rows((r_cam @ normalize_rows(key_dir_raw).T).T)[0]

    fill_dir_raw = np.array([[-0.45, 0.30, 0.40]], dtype=np.float32)
    fill_dir = normalize_rows((r_cam @ normalize_rows(fill_dir_raw).T).T)[0]
    
    n_dot_l_key = np.maximum(md.face_normals @ key_dir, 0.0)
    n_dot_l_fill = np.maximum(md.face_normals @ fill_dir, 0.0)
    
    ambient = 0.42
    shading = ambient + 0.38 * n_dot_l_key + 0.16 * n_dot_l_fill
    base_albedo = np.where(md.is_cap, 0.82, 1.0)
    shading = shading * base_albedo
    face_colors = np.clip(shading, 0.0, 0.88)

    raster = rasterize_flat_shading(screen, depth, md.faces, face_colors, width, height)

    if SUPERSAMPLE > 1:
        raster = cv2.resize(raster, (out_width, out_height), interpolation=cv2.INTER_AREA)

    return raster


# ── AI ISOLATION & ENHANCEMENT FUNCTIONS ─────────────────────────────────────
def add_pixel_ruler(img):
    draw = ImageDraw.Draw(img)
    width, height = img.size
    
    for x in range(0, width, 100):
        draw.line([(x, 0), (x, 20)], fill="red", width=2)
        draw.text((x + 5, 2), str(x), fill="red")
    for x in range(50, width, 100):
        draw.line([(x, 0), (x, 10)], fill="red", width=1)
        
    for y in range(0, height, 100):
        draw.line([(0, y), (20, y)], fill="red", width=2)
        draw.text((2, y + 5), str(y), fill="red")
    for y in range(50, height, 100):
        draw.line([(0, y), (10, y)], fill="red", width=1)
        
    return img

def enhance_and_square_pad(isolated_rgba, padding_pct=5.0):
    alpha = isolated_rgba.getchannel('A')
    mask = alpha.point(lambda p: 255 if p > 200 else 0)
    bbox = mask.getbbox()
    
    if bbox:
        left, top, right, bottom = bbox
        box_w = right - left
        box_h = bottom - top
        
        pad_x = int(box_w * (padding_pct / 100.0))
        pad_y = int(box_h * (padding_pct / 100.0))
        
        img_w, img_h = isolated_rgba.size
        new_left = max(0, left - pad_x)
        new_top = max(0, top - pad_y)
        new_right = min(img_w, right + pad_x)
        new_bottom = min(img_h, bottom + pad_y)
        
        cropped = isolated_rgba.crop((new_left, new_top, new_right, new_bottom))
    else:
        cropped = isolated_rgba

    w, h = cropped.size
    max_dim = max(w, h)
    square_img = Image.new("RGBA", (max_dim, max_dim), (255, 255, 255, 0))
    paste_x = (max_dim - w) // 2
    paste_y = (max_dim - h) // 2
    square_img.paste(cropped, (paste_x, paste_y), cropped)

    rgb_part = square_img.convert("RGB")
    enhancer = ImageEnhance.Contrast(rgb_part)
    enhanced_rgb = enhancer.enhance(1.15) 
    sharpened_rgb = enhanced_rgb.filter(ImageFilter.UnsharpMask(radius=2, percent=120, threshold=3))
    
    r, g, b = sharpened_rgb.split()
    final_rgba = Image.merge("RGBA", (r, g, b, square_img.getchannel('A')))
    return final_rgba

def apply_ai_isolation(pil_img, session, bg_color, padding_pct, ticks):
    w, h = pil_img.size
    init_res = f"{w}x{h}"
    
    isolated_rgba = remove(pil_img, session=session)
    isolated_rgba = enhance_and_square_pad(isolated_rgba, padding_pct=padding_pct)

    final_res = f"{isolated_rgba.width}x{isolated_rgba.height}"

    r, g, b, alpha = isolated_rgba.split()
    gray_base = Image.merge("RGB", (r, g, b)).convert("L")
    gray_rgba = Image.merge("RGBA", (gray_base, gray_base, gray_base, alpha))

    if bg_color.lower() == "transparent":
        if ticks:
            gray_rgba = add_pixel_ruler(gray_rgba)
        final_image = gray_rgba
    else:
        color_rgb = (255, 255, 255, 255) if bg_color.lower() == "white" else (0, 0, 0, 255)
        background = Image.new("RGBA", gray_rgba.size, color_rgb)
        final_image = Image.alpha_composite(background, gray_rgba)
        
        if ticks:
            final_image = add_pixel_ruler(final_image)
        final_image = final_image.convert("RGB")
        
    return final_image, init_res, final_res

# ── EXTRINSICS GENERATION ──────────────────────────────────────────────────
def save_extrinsics(azimuth: float, pitch: float, r: float, z: float, output_path: Path):
    """Generates OpenCV .npz extrinsics strictly matched to the fixed camera view."""
    azim_rad = math.radians(azimuth)
    pitch_rad = math.radians(pitch)

    eye = np.array([
        r * math.sin(azim_rad),
        r * math.cos(azim_rad),
        z
    ], dtype=np.float32)

    forward = np.array([
        -math.cos(pitch_rad) * math.sin(azim_rad),
        -math.cos(pitch_rad) * math.cos(azim_rad),
        -math.sin(pitch_rad)
    ], dtype=np.float32)
    
    world_up = np.array([0.0, 0.0, 1.0], dtype=np.float32)
    
    right = np.cross(forward, world_up)
    right /= np.maximum(np.linalg.norm(right), 1e-8)
    
    cam_up = np.cross(right, forward)
    
    R = np.vstack([right, -cam_up, forward])
    
    tvec = -R @ eye
    tvec = tvec.reshape(3, 1)
    rvec, _ = cv2.Rodrigues(R)
    
    np.savez(output_path, rvec=rvec, tvec=tvec, R=R)


MODEL_NUMBER_PATTERN = re.compile(r"model_(\d+)$")

def parse_model_number(path: Path) -> int | None:
    match = MODEL_NUMBER_PATTERN.match(path.stem)
    return int(match.group(1)) if match else None


def resolve_stl_paths(input_dir: Path | None, explicit: str | None, model_start: int, model_end: int) -> List[Path]:
    if explicit:
        path = Path(explicit).expanduser().resolve()
        if not path.exists():
            raise FileNotFoundError(path)
        return [path]

    if not input_dir:
        raise ValueError("Must provide either --input-dir or --input-stl.")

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


def get_synchronized_run_id(calib_dir: Path, original_dir: Path, isolated_dir: Path) -> int:
    """Scans all output directories and perfectly links the next ID across all generated files."""
    max_id = 0
    
    def extract_id(filename: str, ext: str) -> int:
        match = re.search(r'_(\d+)\.' + ext + r'$', filename)
        return int(match.group(1)) if match else 0
        
    for f in calib_dir.glob("dummy_extrinsics_*.npz"):
        max_id = max(max_id, extract_id(f.name, "npz"))
        
    for f in original_dir.glob("*.png"):
        max_id = max(max_id, extract_id(f.name, "png"))
        
    for f in isolated_dir.glob("*.png"):
        max_id = max(max_id, extract_id(f.name, "png"))
        
    return max_id + 1


# ── MULTIPROCESSING WORKERS ─────────────────────────────────────────────────
_WORKER_ORIGINAL_DIR: Path | None = None
_WORKER_ISOLATED_DIR: Path | None = None
_WORKER_LAYER_NUM: int | None = None
_WORKER_LAYER_HEIGHT_MM: float | None = None
_WORKER_WH: Tuple[int, int] | None = None
_WORKER_CAMERA_R: float | None = None
_WORKER_CAMERA_Z_CLEARANCE: float | None = None
_WORKER_CAMERA_PITCH: float | None = None
_WORKER_AZIM: float | None = None
_WORKER_FOV: float | None = None
_WORKER_FOV_AXIS: str | None = None
_WORKER_K: np.ndarray | None = None
_WORKER_DIST: np.ndarray | None = None
_WORKER_REMBG_SESSION = None
_WORKER_BG_COLOR: str | None = None
_WORKER_PADDING: float | None = None
_WORKER_TICKS: bool | None = None
_WORKER_ALIGN_FRONT: bool | None = None

def _init_worker(
    original_dir: Path, isolated_dir: Path, layer_num: int, layer_height_mm: float, 
    width: int, height: int, camera_r: float, camera_z_clearance: float, camera_pitch: float, azim: float, 
    fov: float, fov_axis: str, K: np.ndarray | None, dist: np.ndarray | None,
    bg_color: str, padding: float, ticks: bool, align_front: bool
) -> None:
    global _WORKER_ORIGINAL_DIR, _WORKER_ISOLATED_DIR, _WORKER_LAYER_NUM, _WORKER_LAYER_HEIGHT_MM, _WORKER_WH
    global _WORKER_CAMERA_R, _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, _WORKER_AZIM, _WORKER_FOV, _WORKER_FOV_AXIS
    global _WORKER_K, _WORKER_DIST, _WORKER_REMBG_SESSION, _WORKER_BG_COLOR, _WORKER_PADDING, _WORKER_TICKS, _WORKER_ALIGN_FRONT
    
    _WORKER_ORIGINAL_DIR = original_dir
    _WORKER_ISOLATED_DIR = isolated_dir
    _WORKER_LAYER_NUM = layer_num
    _WORKER_LAYER_HEIGHT_MM = layer_height_mm
    _WORKER_WH = (width, height)
    _WORKER_CAMERA_R = camera_r
    _WORKER_CAMERA_Z_CLEARANCE = camera_z_clearance
    _WORKER_CAMERA_PITCH = camera_pitch
    _WORKER_AZIM = azim
    _WORKER_FOV = fov
    _WORKER_FOV_AXIS = fov_axis
    _WORKER_K = K
    _WORKER_DIST = dist
    _WORKER_BG_COLOR = bg_color
    _WORKER_PADDING = padding
    _WORKER_TICKS = ticks
    _WORKER_ALIGN_FRONT = align_front
    
    import onnxruntime as ort
    
    sess_opts = ort.SessionOptions()
    sess_opts.intra_op_num_threads = 1
    sess_opts.inter_op_num_threads = 1
    sess_opts.execution_mode = ort.ExecutionMode.ORT_SEQUENTIAL
    
    _WORKER_REMBG_SESSION = new_session(
        "isnet-general-use",
        providers=["CPUExecutionProvider"],
        sess_options=sess_opts
    )

def _render_worker(task_data: Tuple[int, Path]) -> Tuple[str, str, str]:
    file_id, stl_path = task_data
    width, height = _WORKER_WH
    
    mesh = load_mesh(stl_path)
    partition_mm = _WORKER_LAYER_NUM * _WORKER_LAYER_HEIGHT_MM
    md = MeshData(mesh, align_front=_WORKER_ALIGN_FRONT, partition_mm=partition_mm)
    
    norm_r = _WORKER_CAMERA_R / md.scale
    
    img = render_single_view(
        md, width, height, _WORKER_AZIM, norm_r, 
        _WORKER_CAMERA_Z_CLEARANCE, _WORKER_CAMERA_PITCH, _WORKER_FOV, 
        _WORKER_FOV_AXIS, _WORKER_K, _WORKER_DIST
    )
    
    fname = f"Layer_{_WORKER_LAYER_NUM}_{file_id}.png"
    
    gray = np.clip(img * 255.0, 0, 255).astype(np.uint8)
    original_target = _WORKER_ORIGINAL_DIR / fname
    cv2.imwrite(str(original_target), gray)
    
    pil_img = Image.fromarray(gray).convert("RGB")
    isolated_target = _WORKER_ISOLATED_DIR / f"isolated_{fname}"
    final_image, init_res, final_res = apply_ai_isolation(
        pil_img, _WORKER_REMBG_SESSION, _WORKER_BG_COLOR, _WORKER_PADDING, _WORKER_TICKS
    )
    final_image.save(isolated_target, dpi=(72, 72))
    
    return fname, init_res, final_res


def render_layer_batch(
    stl_paths: List[Path], original_dir: Path, isolated_dir: Path, log_file: Path, 
    width: int, height: int, workers: int, align_front: bool, 
    camera_r: float, camera_z_clearance: float, camera_pitch: float, azim: float, fov: float, fov_axis: str, 
    K: np.ndarray | None, dist: np.ndarray | None, layer_num: int, layer_height_mm: float, 
    bg_color: str, padding: float, ticks: bool, run_id: int
) -> None:
    
    tasks = list(enumerate(stl_paths, start=run_id))
    total = len(tasks)
    
    print(f"Processing {total} models for Layer {layer_num} ({layer_num * layer_height_mm:.2f}mm) …")
    
    t0 = time.time()
    ctx = mp.get_context("spawn")
    
    with ctx.Pool(
        processes=workers,
        initializer=_init_worker,
        initargs=(original_dir, isolated_dir, layer_num, layer_height_mm, width, height, 
                  camera_r, camera_z_clearance, camera_pitch, azim, fov, fov_axis, K, dist, 
                  bg_color, padding, ticks, align_front),
    ) as pool:
        
        with open(log_file, mode='a', newline='') as f:
            writer = csv.writer(f)
            
            for i, result in enumerate(pool.imap_unordered(_render_worker, tasks, chunksize=1)):
                fname, init_res, final_res = result
                writer.writerow([fname, init_res, final_res, "72x72", "72x72"])
                
                if (i + 1) % 10 == 0 or (i + 1) == total:
                    elapsed = time.time() - t0
                    rate = (i + 1) / elapsed
                    eta = (total - i - 1) / max(rate, 1e-8)
                    print(f"  [{i + 1:>{len(str(total))}}/{total}] {rate:.1f} models/s  ETA {eta / 60:.1f} min")

    elapsed = time.time() - t0
    print(f"  Done – Layer {layer_num} complete in {elapsed / 60:.1f} min")


def main() -> None:
    parser = argparse.ArgumentParser(description="Unified STL Renderer, AI Isolator, and NPZ Extrinsics Generator.")
    
    input_group = parser.add_mutually_exclusive_group(required=True)
    input_group.add_argument("--input-dir", default=None, help="Directory containing input STLs")
    input_group.add_argument("--input-stl", default=None, help="Process only this one STL.")
    
    parser.add_argument("--output-dir", default=".", help="Root directory for generated images")
    
    parser.add_argument("--model-start", type=int, default=MODEL_NUMBER_START)
    parser.add_argument("--model-end", type=int, default=MODEL_NUMBER_END)
    
    parser.add_argument("--layers", type=int, nargs="+", required=True)
    parser.add_argument("--layer-height-mm", type=float, default=0.2)
    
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
    parser.add_argument("--azim", type=float, default=0.0, help="Single fixed azimuth angle in degrees")
    parser.add_argument("--workers", type=int, default=os.cpu_count() or 1)
    
    parser.add_argument("--bg", default="white", choices=["white", "black", "transparent"])
    parser.add_argument("--pad", type=float, default=5.0)
    parser.add_argument("--ticks", action="store_true")
    parser.add_argument("--log", type=str, default="crop_log.csv")
    
    args = parser.parse_args()

    input_dir = Path(args.input_dir).expanduser().resolve() if args.input_dir else None
    base_output_dir = Path(args.output_dir).expanduser().resolve()
    
    original_dir = base_output_dir / "_synth_views"
    isolated_dir = base_output_dir / "_isolated_images"
    calib_dir = Path("brio_calib").resolve()
    
    original_dir.mkdir(parents=True, exist_ok=True)
    isolated_dir.mkdir(parents=True, exist_ok=True)
    calib_dir.mkdir(parents=True, exist_ok=True)
    
    # Establish the single unified ID globally
    run_id = get_synchronized_run_id(calib_dir, original_dir, isolated_dir)
    npz_target = calib_dir / f"dummy_extrinsics_{run_id}.npz"
    
    save_extrinsics(args.azim, args.camera_pitch, args.camera_r, args.camera_z, npz_target)
    print(f"\n[{'-'*40}]")
    print(f"Locked Batch ID: {run_id}")
    print(f"Saved static camera setup extrinsics to: {npz_target}")
    print(f"[{'-'*40}]\n")
    
    log_file = base_output_dir / args.log
    if not log_file.exists():
        with open(log_file, mode='w', newline='') as f:
            csv.writer(f).writerow(["Filename", "Initial_Resolution", "Final_Resolution", "Initial_PPI", "Final_PPI"])

    stl_paths = resolve_stl_paths(input_dir, args.input_stl, args.model_start, args.model_end)
    workers = max(1, min(args.workers, len(stl_paths)))
    
    K, dist = None, None
    if args.k_matrix and args.dist_coeff:
        def load_calib(path):
            return np.load(path) if path.endswith('.npy') else np.loadtxt(path)
        K = load_calib(args.k_matrix).astype(np.float32)
        dist = load_calib(args.dist_coeff).astype(np.float32)

    t_all = time.time()
    
    for layer_num in args.layers:
        print(f"\n{'='*50}")
        print(f"=== Starting Unified Generation for Layer {layer_num} ===")
        print(f"{'='*50}")
        
        render_layer_batch(
            stl_paths, original_dir, isolated_dir, log_file, args.width, args.height, workers,
            not args.no_align_front, args.camera_r, args.camera_z, args.camera_pitch, args.azim,
            args.fov, args.fov_axis, K, dist, layer_num, args.layer_height_mm,
            args.bg, args.pad, args.ticks, run_id
        )

    print(f"\nPipeline complete in {(time.time() - t_all) / 60:.1f} min")

if __name__ == "__main__":
    main()