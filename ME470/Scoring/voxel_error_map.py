#!/usr/bin/env python
"""Aligns a parent (ground-truth) STL with a reconstruction of it -- e.g. a
Hunyuan3D 3.1 reconstruction.glb -- and maps the difference from target (DFT)
between them.

    python voxel_error_map.py --parent part.stl \\
        --reconstruction Output/Hunyuan3D-3.1-web_<ts>/Head_On_1/reconstruction.glb

1. Registration: the reconstruction is rotated, translated and uniformly scaled
   onto the parent with Hossein/Scripts/align_and_score.py's
   register_to_reference (PCA + FPFH/RANSAC candidates, multi-scale ICP,
   collapse-proof scale polish). Image-to-3D outputs have arbitrary scale and
   axes, so the scale step matters; afterwards everything is in parent units.
   With --recon-up (e.g. y for GLB exports) the reconstruction is kept upright
   instead and only yaw, translation and scale are searched -- use it when a
   free rotation lands the part on its side (near-cubic parts).
2. Reference length and height: --rest-on-base slides the reconstruction along
   the up axis so its bottom sits on the parent's bottom, as the print sits on
   the table. --scale-from base then SETS the scale from the parent STL: the
   reconstruction is rescaled about the parent's base center until its base
   width -- the long side of the footprint's minimum-area rectangle, on a
   MeshLab section REF_SLICE_MM above the bottom (51.20 mm on every Empire
   parent) -- equals the parent's. Width, not depth: a head-on photo looks
   straight at the wide face, so the footprint's depth never appears in it and
   the Head_On reconstructions guess it (their footprints come out nearly
   square); every photo shows the width. A best-fit scale hides an overall size error
   by spreading it over the surface; this keeps it. The height check (height_*)
   compares the two heights along the up axis: with a base-true scale, a wrong
   height/width proportion shows up there (negative = reconstruction too short).
3. DFT (difference from target), in microns: DFT_POINTS area-uniform samples of
   each mesh's surface, each one's POINT-TO-SURFACE distance to the other mesh
   (the closest point anywhere on its triangles, open3d
   RaycastingScene.compute_distance -- not point-to-nearest-point, so a coarse
   mesh with large faces is not penalized for having few vertices). Only
   exterior samples count -- ones visible from outside along at least one of
   EXTERIOR_DIRS directions -- so internal faces (the Empire STLs' base and
   tower blocks meet at hidden faces the reconstruction has nothing near) are
   not scored. dft_body_* pools both meshes' exterior samples; the map colors
   each one by its DFT on an ABSOLUTE scale (0 to --color-limit-um, default
   5000 um) shared by every run.
4. Surfaces seen in the photo (--input-mask, the background-removed photo): the
   photo's camera is found by matching the parent's silhouette to the photo's
   mask (perspective; azimuth, elevation, roll, distance), with the
   reconstruction's front axis (--recon-front, +z for GLB) choosing between the
   two mirror-image poses a near-symmetric part allows. The silhouette IoU
   (overlap / union of the two outlines) says how well that pose explains the
   photo. A sample is seen when a ray from it to that camera is unobstructed;
   dft_seen_* / dft_unseen_* split the DFT that way. Unseen surfaces are drawn
   faded, and the video starts from the photo's view.
5. Voxel IoU: both meshes are voxelized as SOLIDS on one grid of fixed
   --voxel-um voxels (250 um, the same for every part) by open3d ray-parity
   voting, for IoU / Dice and missing / extra volume. --fill-cavities scores a
   hollow or paper-thin reconstruction by its outer shape (surface voxels as
   wall, each horizontal slice filled inside its outline).

Outputs, named <reconstruction>_vs_<parent>_*, in --out-dir (default: next to
the reconstruction):
    _dft_map.png        -- input photo, DFT map from 5 views, colorbar, DFT
                           histogram (whole body and seen in photo), metrics
    _metrics.csv        -- DFT (whole body / seen / not seen), IoU, height,
                           reference length, photo camera, registration, and mesh
                           fidelity (vertices, triangles, mean edge length, area,
                           DFT sample spacing) of both meshes
    _dft_samples.npz    -- every surface sample: point, mesh, DFT (um), exterior, seen
    _dft_vs_height.png/.csv -- mean DFT per SLICE_MM horizontal slice vs. height above
                           the base, seen in the photo and whole body (16:9)
    _dft_surfaces.ply   -- the exterior samples colored by DFT (MeshLab/CloudCompare)
    _parent_heatmap.glb -- parent surface colored by DFT (PowerPoint / 3D Viewer)
    _photo_camera.json / _photo_camera_check.png -- photo camera pose and its silhouette fit
    _orbit.mp4          -- turntable video, input photo | parent | aligned
                           reconstruction | DFT map, starting from the photo's view (H.264)
    _aligned.stl        -- the reconstruction after registration, in parent units

Runs with plain `python voxel_error_map.py ...` from any environment -- it
re-launches itself under the `hunyuan3d31` conda env (open3d, trimesh, pandas).
"""
from __future__ import annotations

import argparse
import importlib.util
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))

from _common.env_launch import ensure_env  # noqa: E402

ensure_env("hunyuan3d31")

import matplotlib  # noqa: E402

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402
import open3d as o3d  # noqa: E402
import pandas as pd  # noqa: E402
import trimesh  # noqa: E402
from matplotlib import cm, colormaps, colors  # noqa: E402
from scipy import ndimage  # noqa: E402

# Reuse the team's registration instead of re-implementing it.
_AAS_PATH = ROOT.parent / "Scoring" / "align_and_score.py"
_spec = importlib.util.spec_from_file_location("align_and_score", _AAS_PATH)
aas = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(aas)

CMAP = "RdYlGn_r"  # colored by DFT: green = low, red = high
SLIDE_IN, SLIDE_DPI = (13.333, 7.5), 200  # figure = one 16:9 PowerPoint slide (2667 x 1500 px)
VIDEO_PX = (1920, 1080)  # orbit video and camera-check image, 16:9
RECON_COLOR = "#6FA8DC"  # light blue for the reconstruction in the video (the parent keeps aas.GT_COLOR orange)
MAX_GRID_VOXELS = 80_000_000
VOXEL_UM = 250.0  # voxel edge for IoU, the same for every part
DFT_POINTS = 400_000  # area-uniform surface samples per mesh for the DFT (also what the video draws)
EXTERIOR_DIRS = 64  # directions tried when deciding whether a surface sample can be seen from outside
UM = 1000.0  # microns per parent unit (parent STLs are in mm)
COLOR_LIMIT_UM = 5000.0  # absolute colorbar top, shared by every run so maps are comparable
AUTO_FILL_BELOW = 0.5  # --fill-cavities auto: fill when the raw recon has < this share of the parent's voxels
POSE_RENDER_PX, POSE_MASK_PX = 200, 128  # silhouette render size / compared mask size for the photo-camera search
POSE_DISTANCES = (1.2, 1.5, 2.0, 2.5, 4.0, 8.0, 50.0)  # photo-camera distances searched, in bounding radii
REF_SLICE_MM = 1.0  # height above the parent's bottom where the base width is measured
SLICE_MM = 1.0  # slice thickness for the DFT-vs-height profile
SLICE_MIN_SAMPLES = 50  # slices with fewer samples than this are left out of the profile
DISTANCE_METRIC = ("point-to-surface: each surface sample's distance to the closest point on the other mesh's "
                   "triangles (open3d RaycastingScene.compute_distance); not point-to-nearest-point/vertex")


def load_mesh(path: Path) -> o3d.geometry.TriangleMesh:
    """STL/OBJ/PLY/GLB -> cleaned open3d mesh. GLB scenes (Hunyuan exports) are
    flattened with their node transforms applied."""
    tm = trimesh.load(path, force="mesh", process=False)
    m = o3d.geometry.TriangleMesh(
        o3d.utility.Vector3dVector(np.asarray(tm.vertices, dtype=np.float64)),
        o3d.utility.Vector3iVector(np.asarray(tm.faces, dtype=np.int32)),
    )
    m.remove_duplicated_vertices()
    m.remove_duplicated_triangles()
    m.remove_degenerate_triangles()
    m.remove_unreferenced_vertices()
    if len(m.triangles) == 0:
        raise ValueError(f"{path} has no triangles")
    return m


def raycast_scene(mesh: o3d.geometry.TriangleMesh) -> o3d.t.geometry.RaycastingScene:
    scene = o3d.t.geometry.RaycastingScene()
    scene.add_triangles(o3d.t.geometry.TriangleMesh.from_legacy(mesh))
    return scene


def make_grid(parent, recon, pitch: float):
    """Voxel centers (float32) covering both meshes (+1 voxel pad) at a fixed pitch (mm)."""
    pv, rv = np.asarray(parent.vertices), np.asarray(recon.vertices)
    lo = np.minimum(pv.min(0), rv.min(0)) - pitch
    hi = np.maximum(pv.max(0), rv.max(0)) + pitch
    shape = tuple(int(n) for n in np.ceil((hi - lo) / pitch))
    if int(np.prod(shape)) > MAX_GRID_VOXELS:
        raise ValueError(f"grid {tuple(shape)} is too large -- raise --voxel-um "
                         "(or check the registration: a badly scaled reconstruction inflates the grid)")
    centers = np.empty((int(np.prod(shape)), 3), np.float32)
    for i in range(3):
        axis = (lo[i] + pitch * (np.arange(shape[i]) + 0.5)).astype(np.float32)
        centers[:, i] = np.broadcast_to(axis[tuple(slice(None) if j == i else None for j in range(3))],
                                        shape).reshape(-1)
    return centers, shape, pitch


def occupancy(scene, points: np.ndarray, chunk: int = 2_000_000) -> np.ndarray:
    out = np.empty(len(points), dtype=bool)
    for s in range(0, len(points), chunk):
        q = o3d.core.Tensor(points[s:s + chunk], dtype=o3d.core.Dtype.Float32)
        out[s:s + chunk] = scene.compute_occupancy(q, nsamples=5).numpy() > 0
    return out


def surface_distance(scene, points: np.ndarray) -> np.ndarray:
    if len(points) == 0:
        return np.zeros(0)
    q = o3d.core.Tensor(points.astype(np.float32), dtype=o3d.core.Dtype.Float32)
    return scene.compute_distance(q).numpy().astype(np.float64)


def fill_cavities(in_r: np.ndarray, scene, centers: np.ndarray, shape, pitch: float, up: str) -> np.ndarray:
    """Solid version of a hollow or paper-thin reconstruction. Every voxel the
    surface passes through counts as wall (a sheet thinner than a voxel is
    otherwise invisible to occupancy); each horizontal slice (across `up`) is
    then filled inside its closed outlines, which also closes open-bottomed
    shells, and a final 3D fill catches pockets left between slices (ledges).
    Returns the new flat mask."""
    wall = (in_r | (surface_distance(scene, centers) <= pitch * np.sqrt(3) / 2)).reshape(shape)
    w = np.moveaxis(wall, "xyz".index(up[-1]), -1)
    sliced = np.stack([ndimage.binary_fill_holes(w[..., k]) for k in range(w.shape[-1])], axis=-1)
    solid = ndimage.binary_fill_holes(sliced)
    return np.moveaxis(solid, -1, "xyz".index(up[-1])).reshape(-1)


def base_width(mesh, up: str, height: float) -> float:
    """Width of the mesh's cross-section on the plane `height` along axis `up`: the
    long side of its minimum-area bounding rectangle -- the wide face of the
    rectangular Empire base (51.20 mm on every parent). Section by
    Trimesh, rectangle by OpenCV. NaN when the plane misses the mesh."""
    import cv2
    import trimesh
    import numpy as np

    # Build a Trimesh object without strict mesh processing
    verts = np.asarray(mesh.vertices, dtype=np.float64)
    faces = np.asarray(mesh.triangles, dtype=np.int32)
    tm = trimesh.Trimesh(vertices=verts, faces=faces, process=False)

    # Set up slicing plane origin and normal vector
    axis_idx = "xyz".index(up[-1].lower())
    normal = [0.0, 0.0, 0.0]
    normal[axis_idx] = 1.0
    origin = [0.0, 0.0, 0.0]
    origin[axis_idx] = height

    # Slice the mesh with plane
    section = tm.section(plane_origin=origin, plane_normal=normal)
    if section is None or len(section.vertices) < 3:
        return float("nan")

    # Project 3D line vertices to 2D by dropping the 'up' axis
    pts_2d = np.delete(section.vertices, axis_idx, axis=1)

    _, (w, h), _ = cv2.minAreaRect(pts_2d.astype(np.float32))
    return float(max(w, h))


def view_dir(az: float, el: float) -> np.ndarray:
    """Unit vector from the part toward a camera at azimuth/elevation (degrees; z up,
    azimuth 0 = +X), the same convention as the orbit video and the PNG views."""
    a, e = np.radians(az), np.radians(el)
    return np.array([np.cos(e) * np.cos(a), np.cos(e) * np.sin(a), np.sin(e)])


def _mask_square(m: np.ndarray, n: int = POSE_MASK_PX) -> np.ndarray:
    """Binary mask cropped to its bounding box, centered on a square, resized to n x n --
    so a photo mask and a rendered silhouette compare regardless of scale and position."""
    import cv2
    ys, xs = np.nonzero(m)
    m = m[ys.min():ys.max() + 1, xs.min():xs.max() + 1].astype(np.uint8) * 255
    h, w = m.shape
    s = max(h, w)
    sq = np.zeros((s, s), np.uint8)
    sq[(s - h) // 2:(s - h) // 2 + h, (s - w) // 2:(s - w) // 2 + w] = m
    return cv2.resize(sq, (n, n), interpolation=cv2.INTER_AREA) > 127


def _silhouette(scene, center, rad, az, el, dist, res: int = POSE_RENDER_PX) -> np.ndarray:
    """Perspective silhouette of a mesh from a pinhole camera at (az, el), dist bounding
    radii from its center, by casting one ray per pixel. The field of view just contains
    the bounding sphere; framing does not matter because masks are compared cropped."""
    d = view_dir(az, el)
    right = np.cross(-d, [0.0, 0.0, 1.0])
    right /= np.linalg.norm(right)
    up = np.cross(right, -d)
    t = 1.05 / np.sqrt(dist * dist - 1)  # tan of the half-angle subtended by the bounding sphere
    g = np.linspace(-t, t, res)
    uu, vv = np.meshgrid(g, -g)
    dirs = -d + uu[..., None] * right + vv[..., None] * up
    dirs /= np.linalg.norm(dirs, axis=-1, keepdims=True)
    eye = center + dist * rad * d
    rays = np.concatenate([np.broadcast_to(eye, (res * res, 3)), dirs.reshape(-1, 3)], 1).astype(np.float32)
    hit = np.isfinite(scene.cast_rays(o3d.core.Tensor(rays))["t_hit"].numpy())
    return hit.reshape(res, res).astype(np.uint8) * 255


def estimate_photo_camera(parent, mask: np.ndarray, front_az: float | None) -> dict:
    """Camera of the input photo, found by matching the parent's silhouette to the photo's
    background-removal mask with a perspective (pinhole) camera: azimuth, elevation,
    in-plane roll and distance are searched coarsely, then refined. Distance matters for
    the tall parts, which were photographed close: their tops shrink in the photo, and a
    distant-camera (orthographic) match mistook that for the narrower face 90 degrees
    away. The Empire parts look nearly the same from opposite sides, so the silhouette
    alone gives two answers ~180 degrees apart; the reconstruction's front axis (the side
    Hunyuan built facing the camera) picks the one within 90 degrees of it. Returns az,
    el, roll, distance, the camera position (eye), IoU, the rejected mirror candidate,
    and the matched silhouette/mask for the check image."""
    import cv2
    scene = raycast_scene(parent)
    P = np.asarray(parent.vertices)
    center, rad = (P.min(0) + P.max(0)) / 2, float(np.linalg.norm(P.max(0) - P.min(0))) / 2
    target = _mask_square(mask)
    rc = POSE_RENDER_PX / 2

    def rolled(s, roll):
        return _mask_square(cv2.warpAffine(s, cv2.getRotationMatrix2D((rc, rc), roll, 1.0),
                                           (POSE_RENDER_PX, POSE_RENDER_PX)) > 127)

    def search(azs, els, rolls, dists):
        out = []
        for dist in dists:
            for el in els:
                for az in azs:
                    s = _silhouette(scene, center, rad, az, el, dist)
                    for roll in rolls:
                        sm = rolled(s, roll)
                        out.append((float((sm & target).sum() / (sm | target).sum()), float(az % 360), float(el),
                                    float(roll), float(dist)))
        return sorted(out, reverse=True)

    coarse = search(np.arange(0, 360, 10), np.arange(0, 85, 10), np.arange(-12, 13, 4), POSE_DISTANCES)

    def off(a):
        return 0.0 if front_az is None else abs((a - front_az + 180) % 360 - 180)
    best = next(c for c in coarse if off(c[1]) <= 90) if front_az is not None else coarse[0]
    mirror = next((c for c in coarse if abs((c[1] - best[1] + 180) % 360 - 180) >= 150), None)
    iou, az, el, roll, dist = search(best[1] + np.arange(-6, 7, 2), np.clip(best[2] + np.arange(-6, 7, 2), 0, 89),
                                     best[3] + np.arange(-3, 4, 1.5), [best[4] / 1.25, best[4], best[4] * 1.25])[0]
    return {"az": az, "el": el, "roll": roll, "dist_radii": dist, "iou": iou,
            "eye": center + dist * rad * view_dir(az, el),
            "mirror_iou": mirror[0] if mirror else float("nan"), "mirror_az": mirror[1] if mirror else float("nan"),
            "silhouette": rolled(_silhouette(scene, center, rad, az, el, dist), roll), "mask": target}


def save_photo_camera(out_dir: Path, stem: str, mask_path: Path, cam: dict, d: np.ndarray) -> None:
    """Keeps the photo-camera result for later: _photo_camera.json (pose, direction, fit)
    and _photo_camera_check.png (photo cutout | parent silhouette at that pose | overlay)."""
    import json
    import cv2
    from PIL import Image
    json.dump({"method": "perspective silhouette match of the parent to the photo's background-removal mask; "
                         "mirror pose rejected using the reconstruction's front axis",
               "azimuth_deg": cam["az"], "elevation_deg": cam["el"], "roll_deg": cam["roll"],
               "distance_bounding_radii": cam["dist_radii"], "camera_position_mm": np.asarray(cam["eye"]).tolist(),
               "silhouette_iou": cam["iou"], "mirror_azimuth_deg": cam["mirror_az"], "mirror_iou": cam["mirror_iou"],
               "direction_part_to_camera": d.tolist(), "convention": "z up, azimuth 0 = +X, counterclockwise"},
              open(out_dir / f"{stem}_photo_camera.json", "w"), indent=2)
    W, H = VIDEO_PX
    n = 560  # panel size
    rgba = np.asarray(Image.open(mask_path).convert("RGBA"))
    ys, xs = np.nonzero(rgba[..., 3] > 127)
    crop = rgba[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    h, w = crop.shape[:2]
    sq = np.full((max(h, w), max(h, w), 3), 255, np.uint8)
    y0, x0 = (sq.shape[0] - h) // 2, (sq.shape[1] - w) // 2
    a = crop[..., 3:] / 255.0
    sq[y0:y0 + h, x0:x0 + w] = (crop[..., :3] * a + 255 * (1 - a)).astype(np.uint8)
    k = POSE_MASK_PX
    sil = np.full((k, k, 3), 255, np.uint8)
    sil[cam["silhouette"]] = (217, 80, 10)
    ov = np.full((k, k, 3), 255, np.uint8)
    ov[cam["mask"]] = (120, 150, 230)
    ov[cam["silhouette"] & ~cam["mask"]] = (217, 80, 10)
    ov[cam["silhouette"] & cam["mask"]] = (60, 60, 90)
    panels = [cv2.resize(sq, (n, n), interpolation=cv2.INTER_AREA)] + [
        cv2.resize(x, (n, n), interpolation=cv2.INTER_NEAREST) for x in (sil, ov)]
    img = np.full((H, W, 3), 255, np.uint8)
    gap = (W - 3 * n) // 4
    top = 250
    for i, pnl in enumerate(panels):
        img[top:top + n, gap + i * (n + gap):gap + i * (n + gap) + n] = pnl
    captions = ["Photo cutout (background removed)", "Parent silhouette at the fitted camera",
                "Overlap: dark = both, blue = photo only, orange = parent only"]
    img = _draw_text(img, [(f"{stem}: photo camera fit", (40, 40))], size=40, color=(20, 20, 20))
    img = _draw_text(img, [(f"azimuth {cam['az']:.0f}°, elevation {cam['el']:.0f}°, roll {cam['roll']:.0f}°, "
                            f"{cam['dist_radii']:.2g}× bounding radius away   |   silhouette IoU {cam['iou']:.3f}   "
                            f"(rejected mirror pose, azimuth {cam['mirror_az']:.0f}°: IoU {cam['mirror_iou']:.3f})",
                            (40, 110))], size=26, color=(70, 70, 70))
    img = _draw_text(img, [(c, (gap + i * (n + gap), top + n + 24)) for i, c in enumerate(captions)], size=22,
                     color=(60, 60, 60))
    Image.fromarray(img).save(out_dir / f"{stem}_photo_camera_check.png")

def visible_from(scene, pts: np.ndarray, eye: np.ndarray, eps: float) -> np.ndarray:
    """True where a point on the mesh has a clear line of sight to the camera at eye: a
    ray from just off the surface toward it hits nothing on the way. (eye is outside the
    mesh's bounding sphere, so any hit along the ray lies between the point and the camera.)"""
    dirs = eye - pts
    dirs /= np.linalg.norm(dirs, axis=1, keepdims=True)
    rays = np.concatenate([pts + eps * dirs, dirs], 1).astype(np.float32)
    return ~np.isfinite(scene.cast_rays(o3d.core.Tensor(rays))["t_hit"].numpy())


def _sphere_dirs(n: int) -> np.ndarray:
    """n roughly even unit directions (Fibonacci sphere)."""
    i = np.arange(n) + 0.5
    z = 1 - 2 * i / n
    r = np.sqrt(1 - z * z)
    a = np.pi * (1 + 5 ** 0.5) * i
    return np.c_[r * np.cos(a), r * np.sin(a), z]


def exterior_mask(scene, pts: np.ndarray, eps: float, n_dirs: int = EXTERIOR_DIRS) -> np.ndarray:
    """True for surface samples visible from outside along at least one of n_dirs
    directions. Drops internal faces -- e.g. where the Empire STLs' base and tower
    blocks meet -- that the reconstruction has no surface near, so they don't count
    as error."""
    out = np.zeros(len(pts), bool)
    for d in _sphere_dirs(n_dirs):
        m = ~out
        if not m.any():
            break
        rays = np.concatenate([pts[m] + eps * d, np.broadcast_to(d, (int(m.sum()), 3))], 1).astype(np.float32)
        out[m] = ~np.isfinite(scene.cast_rays(o3d.core.Tensor(rays))["t_hit"].numpy())
    return out


def mesh_fidelity(mesh, prefix: str) -> dict:
    """Resolution of a mesh in parent units: vertex / triangle counts (after load_mesh's
    duplicate merge), mean triangle edge length (um) and surface area (mm^2), plus the
    spacing of the DFT's DFT_POINTS area-uniform samples on it (um)."""
    tri = np.asarray(mesh.vertices)[np.asarray(mesh.triangles)]
    edge = float(np.linalg.norm(tri - np.roll(tri, 1, axis=1), axis=2).mean())
    area = float(mesh.get_surface_area())
    return {f"{prefix}_verts": len(mesh.vertices), f"{prefix}_tris": len(mesh.triangles),
            f"{prefix}_mean_edge_um": edge * UM, f"{prefix}_area_mm2": area,
            f"{prefix}_dft_sample_spacing_um": UM * float(np.sqrt(area / DFT_POINTS))}


def dft_stats(prefix: str, d: np.ndarray) -> dict:
    if len(d) == 0:
        return {f"{prefix}_{k}_um": float("nan") for k in ("mean", "rms", "p95", "max")}
    return {f"{prefix}_mean_um": float(d.mean()), f"{prefix}_rms_um": float(np.sqrt((d ** 2).mean())),
            f"{prefix}_p95_um": float(np.percentile(d, 95)), f"{prefix}_max_um": float(d.max())}


def fade(rgb: np.ndarray, mask: np.ndarray, amount: float = 0.7) -> np.ndarray:
    """Blends rgb rows toward light grey where mask is False (surfaces the photo didn't capture)."""
    out = np.array(rgb, dtype=np.float64, copy=True)
    out[~mask] = (1 - amount) * out[~mask] + amount * 0.93
    return out


def abs_norm(vmax: float) -> colors.Normalize:
    return colors.Normalize(vmin=0.0, vmax=vmax)


def color_of(values: np.ndarray, vmax: float) -> np.ndarray:
    return colormaps[CMAP](abs_norm(vmax)(np.minimum(np.abs(values), vmax)))[:, :3]


def parent_heatmap(parent, recon_scene, pitch: float, vmax: float) -> trimesh.Trimesh:
    """Parent surface colored by its distance to the reconstruction surface in um
    (green = close, red = far; the sign is only used to tell inside from outside)."""
    tm = trimesh.Trimesh(np.asarray(parent.vertices), np.asarray(parent.triangles), process=False)
    # Subdivide long edges so vertex colors can resolve error at roughly voxel scale.
    # Visual only; capped near the default --resolution's scale so fine grids don't explode the face count.
    max_edge = max(pitch * 2.0, float(tm.extents.max()) / 64)
    if tm.edges_unique_length.max() > max_edge and len(tm.faces) < 400_000:
        try:
            v, f = trimesh.remesh.subdivide_to_size(tm.vertices, tm.faces, max_edge=max_edge, max_iter=10)
            if len(f) <= 2_000_000:
                tm = trimesh.Trimesh(v, f, process=False)
        except ValueError:  # still too coarse after max_iter: color the unsubdivided parent
            pass
    d = surface_distance(recon_scene, tm.vertices) * UM
    inside_recon = occupancy(recon_scene, tm.vertices.astype(np.float32))
    signed = np.where(inside_recon, d, -d)
    tm.visual.vertex_colors = (np.c_[color_of(signed, vmax), np.ones(len(signed))] * 255).astype(np.uint8)
    return tm


VIEW_FROM = {"Front": "+X", "Right": "+Y", "Back": "-X", "Left": "-Y"}  # camera side of each REG_VIEWS panel


def load_input_image(path: Path | None) -> np.ndarray | None:
    from PIL import Image
    return None if path is None else np.asarray(Image.open(path).convert("RGB"))


def render_figure(m_pts, m_nrm, m_vals, m_vis, body, seen, vmax, metrics, title, path: Path,
                  input_img: np.ndarray | None = None, input_label: str = "") -> None:
    """m_pts/m_nrm/m_vals: the DFT map -- exterior surface samples of both meshes, their
    normals and DFT (um); m_vis: which of them the photo saw (the rest are drawn faded;
    None = no photo). body/seen: DFT samples for the histogram (seen may be None). The
    views are rendered with the orbit video's depth-tested splatting (matplotlib's 3D
    scatter has no depth test, so back surfaces showed through)."""
    cols = color_of(m_vals, vmax) if m_vis is None else fade(color_of(m_vals, vmax), m_vis)
    lo, hi = m_pts.min(0), m_pts.max(0)
    center, radius = (lo + hi) / 2, float(np.linalg.norm(hi - lo)) / 2
    dist = radius / np.tan(np.radians(30.0) / 2) * 1.05
    norm = abs_norm(vmax)

    W, H = SLIDE_IN
    fig = plt.figure(figsize=SLIDE_IN, dpi=SLIDE_DPI)
    fig.text(0.5, 0.975, title, ha="center", va="top", fontsize=12, fontweight="bold", linespacing=1.4)

    # Top row: photo + 5 views, each a tall panel; colorbar at the right.
    n_pan = len(aas.REG_VIEWS) + (input_img is not None)
    x0, x1, y0, ph = 0.01, 0.905, 0.385, 0.47
    pw = (x1 - x0) / n_pan
    px = (int(round(pw * W * SLIDE_DPI)), int(round(ph * H * SLIDE_DPI)))  # render at the slide's resolution
    panels = ([("Input photo", None, None)] if input_img is not None else []) + [
        (label + (f" (from {VIEW_FROM[label]})" if label in VIEW_FROM else ""), elev, azim)
        for label, elev, azim in aas.REG_VIEWS]
    for i, (label, elev, azim) in enumerate(panels):
        ax = fig.add_axes([x0 + i * pw, y0, pw * 0.98, ph])
        ax.imshow(input_img if elev is None else
                  _splat_turntable([(m_pts, cols, 2, m_nrm, 0.35)], 0.25, center, dist, 1, elev, px, az0=azim)[0])
        ax.axis("off")
        fig.text(x0 + (i + 0.49) * pw, y0 + ph + 0.012, label, ha="center", va="bottom", fontsize=9, fontweight="bold")
    if input_img is not None and input_label:
        fig.text(x0 + 0.49 * pw, y0 + ph + 0.008, input_label.removeprefix("Input photo ").strip("()"), ha="center",
                 va="top", fontsize=7, color="#444444")
    cax = fig.add_axes([0.915, y0 + 0.02, 0.011, ph - 0.04])
    cb = fig.colorbar(cm.ScalarMappable(norm=norm, cmap=CMAP), cax=cax, extend="max")
    cb.set_label(f"DFT (µm), fixed 0–{vmax:.0f} scale\ngreen = low, red = high\nfaded = not seen in photo", fontsize=7)
    cb.ax.tick_params(labelsize=7)

    # Bottom left: DFT histogram.
    ax_h = fig.add_axes([0.055, 0.075, 0.40, 0.245])
    bins = np.linspace(0, vmax, 51)
    _, edges, patches = ax_h.hist(np.clip(body, 0, vmax), bins=bins,
                                  weights=np.full(len(body), 100 / max(len(body), 1)), label="whole body")
    for patch, left, right in zip(patches, edges[:-1], edges[1:]):
        patch.set_facecolor(colormaps[CMAP](norm((left + right) / 2)))
    if seen is not None and len(seen):
        ax_h.hist(np.clip(seen, 0, vmax), bins=bins, weights=np.full(len(seen), 100 / len(seen)),
                  histtype="step", color="#1A1A1A", lw=1.2, label="seen in photo")
    ax_h.legend(frameon=False, fontsize=8)
    ax_h.set_xlabel("DFT = point-to-surface distance to the other mesh (µm)", fontsize=8)
    ax_h.set_ylabel("Share of surface samples (%)", fontsize=8)
    ax_h.tick_params(labelsize=7)
    ax_h.set_title(f"Last bar includes everything beyond {vmax:.0f} µm (color limit)", fontsize=7,
                   color="#444444", loc="left")
    ax_h.spines[["top", "right"]].set_visible(False)

    # Bottom right: metrics.
    m = metrics
    row = "{:<32}{:>7.0f}{:>7.0f}{:>7.0f}{:>8.0f}"
    lines = [f"{'DFT (difference from target), µm':<32}{'mean':>7}{'rms':>7}{'95th':>7}{'max':>8}",
             row.format("  Whole body (exterior)", m["dft_body_mean_um"], m["dft_body_rms_um"],
                        m["dft_body_p95_um"], m["dft_body_max_um"])]
    if "dft_seen_mean_um" in m:
        lines += [row.format(f"  Seen in photo ({m['seen_area_pct_parent']:.0f}% of parent)", m["dft_seen_mean_um"],
                             m["dft_seen_rms_um"], m["dft_seen_p95_um"], m["dft_seen_max_um"]),
                  row.format("  Not seen in photo", m["dft_unseen_mean_um"], m["dft_unseen_rms_um"],
                             m["dft_unseen_p95_um"], m["dft_unseen_max_um"])]
    lines += [
        f"  whole body: parent→recon {m['dft_body_parent_to_recon_mean_um']:.0f} µm, "
        f"recon→parent {m['dft_body_recon_to_parent_mean_um']:.0f} µm (means)",
        "",
        f"Voxel IoU {m['voxel_iou']:.3f}   Dice {m['voxel_dice']:.3f}   ({m['voxel_um']:.0f} µm voxels, "
        f"grid {m['grid_shape']})",
        f"  missing {m['missing_vol_pct']:.1f}%, extra {m['extra_vol_pct']:.1f}% of parent volume",
        f"Height: parent {m['height_parent_mm']:.2f} mm, recon {m['height_recon_mm']:.2f} mm, "
        f"error {m['height_error_mm']:+.2f} mm ({m['height_error_pct']:+.1f}%)",
        (f"Scale ×{m['registration_scale']:.4g} (recon units → mm) from base width "
         f"{m['ref_base_width_parent_mm']:.2f} mm; best fit ×{m['registration_scale_fit']:.4g}"
         if m["scale_from"] == "base" else f"Scale ×{m['registration_scale']:.4g} (recon units → mm), best fit"),
    ]
    if "photo_cam_az_deg" in m:
        lines.append(f"Photo camera az {m['photo_cam_az_deg']:.0f}°, el {m['photo_cam_el_deg']:.0f}°, roll "
                     f"{m['photo_cam_roll_deg']:.0f}°; silhouette IoU {m['photo_silhouette_iou']:.3f}")
    lines += [f"Registration fitness {m['registration_fitness']:.3f}, rmse {m['registration_rmse_um']:.0f} µm",
              "Distance: point-to-surface (closest point on the other mesh's triangles)"]
    fig.text(0.50, 0.335, "\n".join(lines), va="top", ha="left", fontsize=7.4, family="monospace", linespacing=1.35)
    fig.savefig(path, dpi=SLIDE_DPI)
    plt.close(fig)

def dft_height_profile(z: np.ndarray, d: np.ndarray, mask: np.ndarray, top: float) -> pd.DataFrame:
    """Mean / RMS DFT of the samples in mask, per SLICE_MM-thick horizontal slice from the
    base (z = 0) to top. Slices with fewer than SLICE_MIN_SAMPLES samples are NaN."""
    edges = np.arange(0.0, top + SLICE_MM, SLICE_MM)
    idx = np.digitize(z[mask], edges) - 1
    dm = d[mask]
    rows = []
    for k in range(len(edges) - 1):
        v = dm[idx == k]
        ok = len(v) >= SLICE_MIN_SAMPLES
        rows.append({"z_mid_mm": (edges[k] + edges[k + 1]) / 2, "n_samples": len(v),
                     "dft_mean_um": float(v.mean()) if ok else np.nan,
                     "dft_rms_um": float(np.sqrt((v ** 2).mean())) if ok else np.nan})
    return pd.DataFrame(rows)


def plot_dft_vs_height(seen: pd.DataFrame | None, body: pd.DataFrame, model: str, title: str, path: Path,
                       h_parent: float, h_recon: float) -> None:
    """One 16:9 slide: mean DFT of each horizontal slice vs. its height above the base,
    for the surfaces seen in the photo (solid) and the whole body (dashed)."""
    fig = plt.figure(figsize=SLIDE_IN, dpi=SLIDE_DPI)
    ax = fig.add_axes([0.08, 0.12, 0.88, 0.72])
    if seen is not None:
        ax.plot(seen["z_mid_mm"], seen["dft_mean_um"], color=_hex_rgb(aas.GT_COLOR), lw=2.2, marker="o", ms=3,
                label=f"{model} -- surfaces seen in the photo")
    ax.plot(body["z_mid_mm"], body["dft_mean_um"], color="#5A6474", lw=1.6, ls="--",
            label=f"{model} -- whole body (exterior)")
    ax.axvline(h_parent, color="#1A1A1A", lw=1, ls=":")
    ax.text(h_parent, 1.0, f"parent top {h_parent:.1f} mm ", transform=ax.get_xaxis_transform(), va="top", ha="right",
            fontsize=10, color="#1A1A1A")
    if abs(h_recon - h_parent) > SLICE_MM:
        ax.axvline(h_recon, color=RECON_COLOR, lw=1, ls=":")
        ax.text(h_recon, 0.93, f"recon top {h_recon:.1f} mm ", transform=ax.get_xaxis_transform(), va="top", ha="right",
                fontsize=10, color="#3A6EA5")
    ax.set_xlabel(f"Height above the base (mm), {SLICE_MM:g} mm slices", fontsize=13)
    ax.set_ylabel("Mean DFT in the slice (µm)", fontsize=13)
    ax.set_xlim(0, max(h_parent, h_recon) * 1.02)
    ax.set_ylim(bottom=0)
    ax.grid(alpha=0.25)
    ax.spines[["top", "right"]].set_visible(False)
    ax.tick_params(labelsize=11)
    ax.legend(frameon=False, fontsize=12, loc="upper left")
    fig.text(0.08, 0.95, title, fontsize=17, fontweight="bold", va="top")
    fig.text(0.08, 0.895, "DFT = point-to-surface distance to the other mesh; samples of both meshes pooled; "
             f"slices with < {SLICE_MIN_SAMPLES} samples omitted", fontsize=10.5, color="#5A6474", va="top")
    fig.savefig(path, dpi=SLIDE_DPI)
    plt.close(fig)


def _hex_rgb(h: str) -> np.ndarray:
    return np.array([int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)])


def _surface_samples(mesh, n: int):
    """Dense surface points + normals for software shading of a mesh. Normals are
    per FACE (flat shading): averaged vertex normals smear shading across the big
    faces and sharp 90-degree edges of low-poly CAD parents (the 6k-triangle
    Empire STLs came out blotchy and streaked, the 1.5M-triangle
    reconstructions did not)."""
    tm = trimesh.Trimesh(np.asarray(mesh.vertices), np.asarray(mesh.triangles), process=False)
    pts, face = trimesh.sample.sample_surface(tm, n, seed=0)
    return np.asarray(pts), tm.face_normals[face]


def _splat_turntable(layers, pitch, center, dist, n_frames, elev, size, fov_deg: float = 30.0,
                     az0: float = 0.0) -> list:
    """Software turntable (perspective camera orbiting `center` at `dist`, z up,
    azimuth 0 = the PNG's Front view). Each layer is (points, rgb 0-1, splat px or
    None = one voxel on screen, normals or None[, shading strength 0-1, default 0.7]). Layers are painted in order and,
    within a layer, far points first so nearer ones cover them. Layers with normals
    are shaded by a headlight (brighter where the surface faces the viewer) and get
    screen-space occlusion fill: a pixel much deeper than its neighbors is something
    seen through a gap between front-surface samples, so it is repainted from the
    surrounding front surface (as are pinholes with no sample at all).

    Plain NumPy instead of open3d's GPU renderer: on this machine Filament silently
    returns black frames for large meshes/point clouds, and sometimes mid-video."""
    import cv2
    from scipy.ndimage import minimum_filter

    w, h = size
    f = (min(w, h) / 2) / np.tan(np.radians(fov_deg) / 2)  # the fov spans the narrower side (tall panels)
    el = np.radians(elev)
    frames = []
    for k in range(n_frames):
        az = np.radians(az0) + 2 * np.pi * k / n_frames
        eye = center + dist * np.array([np.cos(el) * np.cos(az), np.cos(el) * np.sin(az), np.sin(el)])
        fwd = (center - eye) / np.linalg.norm(center - eye)
        right = np.cross(fwd, [0.0, 0.0, 1.0])
        right /= np.linalg.norm(right)
        up = np.cross(right, fwd)
        # Key light above and to the left of the camera. A pure headlight lights both walls of a
        # corner seen at 45 degrees equally, which flattens flat-shaded boxes into one tone.
        light = -fwd + 0.6 * up - 0.5 * right
        light /= np.linalg.norm(light)
        img = np.full((h, w, 3), 255, np.uint8)
        for layer in layers:
            pts, rgb, splat, normals = layer[:4]
            shade = layer[4] if len(layer) > 4 else 0.7
            if len(pts) == 0:
                continue
            rel = pts - eye
            z = rel @ fwd
            u = w / 2 + f * (rel @ right) / z
            v = h / 2 - f * (rel @ up) / z
            col = np.broadcast_to(np.asarray(rgb, dtype=np.float64), pts.shape)
            if normals is not None:
                col = col * (1 - shade + shade * np.abs(normals @ light))[:, None]
            s = splat or int(np.clip(round(f * pitch / dist), 2, 12))  # about one voxel on screen
            order = np.argsort(-z)
            ui = np.round(u[order] - s / 2).astype(int)
            vi = np.round(v[order] - s / 2).astype(int)
            c8 = (np.clip(col[order], 0, 1) * 255).astype(np.uint8)
            zo = z[order]
            depth = np.full((h, w), np.inf)
            for dy in range(s):
                for dx in range(s):
                    x, y = ui + dx, vi + dy
                    ok = (x >= 0) & (x < w) & (y >= 0) & (y < h)
                    # Depth test against earlier offset passes (the far-to-near order only holds within
                    # one pass; without it a far point's corner pixel overwrote a nearer point's).
                    # Within the pass, later (nearer) points overwrite earlier ones.
                    ok[ok] = zo[ok] < depth[y[ok], x[ok]]
                    img[y[ok], x[ok]] = c8[ok]
                    depth[y[ok], x[ok]] = zo[ok]
            if normals is not None:
                covered = np.isfinite(depth)
                # 0.04*dist: well above the depth change across 9 px of a surface seen at a grazing angle (the roof
                # at 20 deg elevation, ~0.01*dist, which 0.012 inpainted white), well below a see-through (far wall)
                seen_through = covered & (depth > minimum_filter(depth, size=9) + 0.04 * dist)
                n_cov = cv2.blur(covered.astype(np.float32), (3, 3))
                pinholes = ~covered & (n_cov >= 5 / 9)
                fill = (seen_through | pinholes).astype(np.uint8)
                if fill.any():
                    img = cv2.inpaint(img, fill, 3, cv2.INPAINT_TELEA)
        frames.append(img)
    return frames


def _colorbar_image(vmax: float, height: int, width: int) -> np.ndarray:
    norm = abs_norm(vmax)
    fig = plt.figure(figsize=(width / 100, height / 100), dpi=100)
    cax = fig.add_axes([0.12, 0.08, 0.14, 0.84])
    cb = fig.colorbar(cm.ScalarMappable(norm=norm, cmap=CMAP), cax=cax, extend="max")
    cb.set_label(f"DFT (µm), fixed 0–{vmax:.0f} scale\ngreen = low   red = high", fontsize=10)
    fig.canvas.draw()
    img = np.asarray(fig.canvas.buffer_rgba())[..., :3].copy()
    plt.close(fig)
    if img.shape[:2] != (height, width):  # matplotlib rounds inch sizes; frames need the exact pixels
        import cv2
        img = cv2.resize(img, (width, height), interpolation=cv2.INTER_AREA)
    return img


def _draw_text(img: np.ndarray, lines, size: int = 22, color=(40, 40, 40)) -> np.ndarray:
    """Draws [(text, (x, y)), ...] with a TrueType font (cv2's Hershey fonts can't do µ or °)."""
    from PIL import Image, ImageDraw, ImageFont
    try:
        font = ImageFont.truetype("arial.ttf", size)
    except OSError:
        font = ImageFont.load_default(size)
    pil = Image.fromarray(img)
    draw = ImageDraw.Draw(pil)
    for text, xy in lines:
        draw.text(xy, text, fill=color, font=font)
    return np.asarray(pil)


def _fit_image(img: np.ndarray, size, margin: int = 16) -> np.ndarray:
    """img letterboxed onto a white canvas of `size` (w, h)."""
    import cv2
    w, h = size
    s = min((w - 2 * margin) / img.shape[1], (h - 2 * margin) / img.shape[0])
    small = cv2.resize(img, (round(img.shape[1] * s), round(img.shape[0] * s)), interpolation=cv2.INTER_AREA)
    out = np.full((h, w, 3), 255, np.uint8)
    y, x = (h - small.shape[0]) // 2, (w - small.shape[1]) // 2
    out[y:y + small.shape[0], x:x + small.shape[1]] = small
    return out


def render_orbit_video(p, r, m, vmax, pitch, title, path: Path, n_frames: int = 72, fps: int = 24,
                       elev: float = 20.0, notes: tuple = (), input_img: np.ndarray | None = None,
                       input_label: str = "Input photo", photo_cam: dict | None = None) -> None:
    """16:9 (VIDEO_PX) side-by-side turntable -- input photo | parent | aligned
    reconstruction | DFT map -- the three 3D panels orbiting in sync (azimuth 0 = camera
    on +X, the PNG's Front panel). p, r: (points, normals, seen mask or None) surface
    samples of the parent and the aligned reconstruction; m: (points, normals, DFT in um,
    seen mask or None) for the DFT map (the exterior samples of both). notes: one list of
    short lines per panel, printed under its label. With photo_cam (the input photo's
    camera) the orbit starts from its view and elevation, and surfaces the photo did not
    capture are drawn faded. Written as H.264 so it plays in PowerPoint and browsers."""
    import imageio.v2 as imageio

    W, H = VIDEO_PX
    cbar_w, title_h = 144, 176
    n_pan = 3 + (input_img is not None)
    panel = ((W - cbar_w) // n_pan, H - title_h)  # tall panels: 444 x 904 with a photo
    (p_pts, p_nrm, p_vis), (r_pts, r_nrm, r_vis), (m_pts, m_nrm, m_vals, m_vis) = p, r, m
    both = np.vstack([p_pts, r_pts])
    lo, hi = both.min(0), both.max(0)
    center = (lo + hi) / 2
    radius = float(np.linalg.norm(hi - lo)) / 2
    dist = radius / np.tan(np.radians(30.0) / 2) * 1.05  # whole part stays in view at every angle

    p_rgb = np.tile(_hex_rgb(aas.GT_COLOR), (len(p_pts), 1))
    r_rgb = np.tile(_hex_rgb(RECON_COLOR), (len(r_pts), 1))
    m_rgb = color_of(m_vals, vmax)
    if p_vis is not None:
        p_rgb, r_rgb, m_rgb = fade(p_rgb, p_vis), fade(r_rgb, r_vis), fade(m_rgb, m_vis)
    az0 = 0.0
    if photo_cam is not None:
        az0, elev = photo_cam["az"], photo_cam["el"]
    panels = [
        ("Parent STL (target)", [(p_pts, p_rgb, 3, p_nrm)]),
        ("Reconstruction (aligned)", [(r_pts, r_rgb, 3, r_nrm)]),
        ("DFT map (exterior surfaces)", [(m_pts, m_rgb, 3, m_nrm, 0.35)]),  # light shading keeps colors true
    ]
    rendered = [_splat_turntable(layers, pitch, center, dist, n_frames, elev, panel, az0=az0) for _, layers in panels]
    labels = [label for label, _ in panels]
    if input_img is not None:
        still = _fit_image(input_img, panel)
        rendered.insert(0, [still] * n_frames)
        labels.insert(0, input_label)

    header = np.full((title_h, W, 3), 255, np.uint8)
    header = _draw_text(header, [(title, (16, 10))], size=24, color=(20, 20, 20))
    header = _draw_text(header, [(label, (i * panel[0] + 16, 50)) for i, label in enumerate(labels)], size=20)
    for i, lines in enumerate(notes):
        header = _draw_text(header, [(t, (i * panel[0] + 16, 80 + 22 * j)) for j, t in enumerate(lines)], size=16,
                            color=(60, 60, 60))
    cbar = _colorbar_image(vmax, panel[1], W - n_pan * panel[0])
    az_x = (n_pan - 3) * panel[0] + 16  # bottom-left of the first 3D panel

    with imageio.get_writer(path, fps=fps, codec="libx264", quality=8, macro_block_size=8) as writer:
        for k in range(n_frames):
            row = np.hstack([fr[k] for fr in rendered] + [cbar])
            az = (az0 + 360 * k / n_frames) % 360
            start = "   = photo view" if photo_cam is not None and k < fps else ""
            row = _draw_text(row, [(f"camera azimuth {az:.0f}°, elevation {elev:.0f}°{start}", (az_x, panel[1] - 50)),
                                   ("(azimuth 0° = Front, from +X)", (az_x, panel[1] - 28))], size=16,
                             color=(90, 90, 90))
            writer.append_data(np.vstack([header, row]))


AXES = {"x": (1, 0, 0), "y": (0, 1, 0), "z": (0, 0, 1), "-x": (-1, 0, 0), "-y": (0, -1, 0), "-z": (0, 0, -1)}
UPRIGHT_YAW_STEP = 15  # degrees between yaw candidates
UPRIGHT_MAX_TILT = 10  # degrees ICP may tip the reconstruction off vertical before a candidate is rejected


def _rotation_between(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    """Smallest rotation taking unit vector a onto unit vector b."""
    v, c = np.cross(a, b), float(np.dot(a, b))
    if np.linalg.norm(v) < 1e-9:
        if c > 0:
            return np.eye(3)
        perp = np.eye(3)[np.argmin(np.abs(a))]  # 180 deg about any axis perpendicular to a
        k = np.cross(a, perp) / np.linalg.norm(np.cross(a, perp))
        return 2 * np.outer(k, k) - np.eye(3)
    vx = np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])
    return np.eye(3) + vx + vx @ vx / (1 + c)


def _tilt_deg(R: np.ndarray, src_up: np.ndarray, up: np.ndarray) -> float:
    """Angle between where R sends the reconstruction's up axis and the parent's up axis."""
    v = R @ src_up
    return float(np.degrees(np.arccos(np.clip(np.dot(v / np.linalg.norm(v), up), -1.0, 1.0))))


def register_upright(parent, recon, recon_up: str, parent_up: str, n_points: int):
    """register_to_reference, but with the reconstruction's up axis locked to the
    parent's: the recon is stood upright first, then only yaw (every
    UPRIGHT_YAW_STEP degrees), translation and uniform scale are searched.
    Candidates that ICP tips more than UPRIGHT_MAX_TILT degrees are rejected.
    Stops near-cubic parts (Empire_25) from registering on their sides.
    Returns (transform, scale, fitness, rmse, tilt_deg)."""
    up, src_up = np.asarray(AXES[parent_up], dtype=float), np.asarray(AXES[recon_up], dtype=float)
    ref_pcd = parent.sample_points_uniformly(n_points)
    test_pcd = recon.sample_points_uniformly(n_points)
    ref_center, test_center = ref_pcd.get_center(), test_pcd.get_center()
    ref_pcd.translate(-ref_center)
    test_pcd.translate(-test_center)
    ref_scale0 = float(np.sqrt(np.mean(np.sum(np.asarray(ref_pcd.points) ** 2, axis=1))))
    test_scale0 = float(np.sqrt(np.mean(np.sum(np.asarray(test_pcd.points) ** 2, axis=1))))
    pre_scale = ref_scale0 / max(test_scale0, 1e-12)
    test_pcd.scale(pre_scale, center=(0.0, 0.0, 0.0))
    voxel = max(ref_scale0 / 40.0, 1e-6)
    sym_thresh = voxel * 2.0

    stand = _rotation_between(src_up, up)
    k = np.array([[0, -up[2], up[1]], [up[2], 0, -up[0]], [-up[1], up[0], 0]])
    screened = []
    for yaw in np.radians(np.arange(0, 360, UPRIGHT_YAW_STEP)):
        init = np.eye(4)
        init[:3, :3] = (np.eye(3) + np.sin(yaw) * k + (1 - np.cos(yaw)) * k @ k) @ stand
        coarse = aas._icp_rigid(test_pcd, ref_pcd, voxel * 6.0, init, max_iter=30)
        T = coarse.transformation if _tilt_deg(coarse.transformation[:3, :3], src_up, up) <= UPRIGHT_MAX_TILT else init
        screened.append((aas._symmetric_fitness(test_pcd, ref_pcd, T, sym_thresh), T))
    screened.sort(key=lambda t: -t[0])

    best_T, best_score = screened[0][1], screened[0][0]
    for _, coarse_T in screened[: aas.REG_SCREEN_KEEP]:
        T = aas._multiscale_icp_rigid(test_pcd, ref_pcd, voxel, coarse_T).transformation
        if _tilt_deg(T[:3, :3], src_up, up) > UPRIGHT_MAX_TILT:
            continue
        score = aas._symmetric_fitness(test_pcd, ref_pcd, T, sym_thresh)
        if score > best_score:
            best_score, best_T = score, T

    polish = min(max(aas._umeyama_scale(test_pcd, ref_pcd, best_T, sym_thresh), aas.MIN_POLISH_SCALE),
                 aas.MAX_POLISH_SCALE)
    polished = best_T.copy()
    polished[:3, :3] *= polish
    score_polished = aas._symmetric_fitness(test_pcd, ref_pcd, polished, sym_thresh)
    if score_polished >= best_score - 0.02:
        best_T, best_score = polished, score_polished

    T_center, T_pre, T_uncenter = np.eye(4), np.eye(4), np.eye(4)
    T_center[:3, 3] = -test_center
    T_pre[:3, :3] *= pre_scale
    T_uncenter[:3, 3] = ref_center
    full = T_uncenter @ best_T @ T_pre @ T_center
    rmse = o3d.pipelines.registration.evaluate_registration(test_pcd, ref_pcd, sym_thresh, best_T).inlier_rmse
    return (full, pre_scale * aas._transform_scale(best_T), float(best_score), float(rmse),
            _tilt_deg(best_T[:3, :3], src_up, up))


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--parent", required=True, type=Path, help="Ground-truth STL (the part that was printed).")
    ap.add_argument("--reconstruction", required=True, type=Path, help="Reconstructed mesh (.glb/.stl/.obj/.ply).")
    ap.add_argument("--out-dir", type=Path, default=None, help="Default: the reconstruction's folder.")
    ap.add_argument("--voxel-um", type=float, default=VOXEL_UM,
                    help="Voxel edge (um) for the IoU grid -- fixed, so every part is voxelized alike.")
    ap.add_argument("--reg-points", type=int, default=aas.REG_N_POINTS, help="Points sampled for registration.")
    ap.add_argument("--color-limit-um", type=float, default=COLOR_LIMIT_UM,
                    help="Top of the DFT colorbar in um. Fixed (not per-run) so maps from different runs "
                         "share one scale; larger errors saturate red.")
    ap.add_argument("--input-image", type=Path, default=None,
                    help="The photo the reconstruction was made from, shown in the figure and video.")
    ap.add_argument("--input-label", default=None, help="Caption for --input-image (default: its file name).")
    ap.add_argument("--input-mask", type=Path, default=None,
                    help="Background-removed input photo (RGBA PNG, e.g. Input_Images_NoBG/<stem>.png). Its alpha "
                         "mask locates the photo's camera by silhouette matching; the surfaces that camera sees are "
                         "marked on the figure/video and scored separately (dft_seen_* columns).")
    ap.add_argument("--model-label", default="Reconstruction",
                    help="Name of the image-to-3D model, used as the plot legend (e.g. 'Hunyuan3D 3.1').")
    ap.add_argument("--recon-front", choices=list(AXES), default="z",
                    help="Reconstruction axis that faced the photo's camera (+z for glTF/GLB, Hunyuan's input view). "
                         "Picks between the two mirror-image camera poses a symmetric part's silhouette allows.")
    ap.add_argument("--video-frames", type=int, default=240,
                    help="Frames in the orbit video (one full turn; 240 at 24 fps = a 10 s turn).")
    ap.add_argument("--video-fps", type=int, default=24)
    ap.add_argument("--no-video", action="store_true", help="Skip the orbit video.")
    ap.add_argument("--seed", type=int, default=0,
                    help="Seed for registration sampling/RANSAC. Registration can land on different "
                         "near-equal alignments run to run, so results are only reproducible with a fixed seed.")
    ap.add_argument("--recon-up", choices=["free", *AXES], default="free",
                    help="Reconstruction's up axis (y for glTF/GLB exports, incl. Hunyuan). Anything but "
                         "'free' keeps it upright during registration: only yaw, translation and scale are "
                         "searched. 'free' (default) allows any rotation.")
    ap.add_argument("--parent-up", choices=list(AXES), default="z", help="Parent STL's up axis.")
    ap.add_argument("--fill-cavities", nargs="?", const="always", default="never",
                    choices=["never", "always", "auto"],
                    help="Score the reconstruction's outer shape: treat surface voxels as wall and fill every "
                         "horizontal slice (across --parent-up) inside its outline. For hollow, open-bottomed or "
                         "paper-thin generated meshes that otherwise count as nearly empty. Adds up to about "
                         "half a voxel of skin, so leave it off for meshes that are already solid. 'auto' fills "
                         f"only when the raw reconstruction voxelizes to under {AUTO_FILL_BELOW:.0%} of the parent's "
                         "volume. Bare --fill-cavities = always.")
    ap.add_argument("--rest-on-base", action="store_true",
                    help="After registration, slide the reconstruction along --parent-up so its bottom sits on the "
                         "parent's bottom, as the print sits on the table. Height error then shows at the top "
                         "instead of being split between both ends by the registration.")
    ap.add_argument("--scale-from", choices=["fit", "base"], default="fit",
                    help="How the reconstruction gets its size in parent mm. 'fit': the registration's best-fit "
                         "uniform scale. 'base': a reference length from the parent STL -- after registering "
                         "(which still sets rotation and position), rescale about the parent's base center so the "
                         "reconstruction's base width (footprint long side, REF_SLICE_MM up) equals the parent's. A "
                         "best fit spreads a size error over the whole surface; 'base' leaves it visible.")
    ap.add_argument("--no-register", action="store_true",
                    help="Skip registration (reconstruction is already aligned in parent units).")
    args = ap.parse_args()
    o3d.utility.random.seed(args.seed)
    np.random.seed(args.seed)

    out_dir = args.out_dir or args.reconstruction.parent
    out_dir.mkdir(parents=True, exist_ok=True)
    stem = f"{args.reconstruction.stem}_vs_{args.parent.stem}"
    if args.reconstruction.stem == "reconstruction":  # harness outputs are all named reconstruction.glb
        stem = f"{args.reconstruction.parent.name}_vs_{args.parent.stem}"

    print(f"Loading {args.parent.name} and {args.reconstruction.name} ...")
    parent, recon = load_mesh(args.parent), load_mesh(args.reconstruction)
    print(f"  parent: {len(parent.triangles):,} tris   reconstruction: {len(recon.triangles):,} tris")

    tilt = float("nan")
    if args.no_register:
        transform, scale, fitness, rmse = np.eye(4), 1.0, float("nan"), float("nan")
    elif args.recon_up != "free":
        print(f"Registering upright (recon {args.recon_up} -> parent {args.parent_up}; yaw + scale only) ...")
        t0 = time.time()
        transform, scale, fitness, rmse, tilt = register_upright(parent, recon, args.recon_up, args.parent_up,
                                                                 args.reg_points)
        print(f"  {time.time() - t0:.1f}s  scale={scale:.4g}  fitness={fitness:.3f}  rmse={rmse:.4g}  "
              f"tilt={tilt:.1f} deg")
    else:
        print("Registering reconstruction onto parent (rigid + uniform scale) ...")
        t0 = time.time()
        transform, scale, fitness, rmse = aas.register_to_reference(parent, recon, n_points=args.reg_points)
        print(f"  {time.time() - t0:.1f}s  scale={scale:.4g}  fitness={fitness:.3f}  rmse={rmse:.4g}")
        if fitness < 0.3:
            print("  WARNING: low registration fitness -- check the figure before trusting the error map.")
    recon.transform(transform)
    fit_scale = scale

    # Reference length from the parent STL: the base width (long side of the footprint, MeshLab section).
    up_i, up_sign = "xyz".index(args.parent_up[-1]), (-1 if args.parent_up.startswith("-") else 1)
    pv = np.asarray(parent.vertices)
    parent_bottom = pv[:, up_i].min() if up_sign > 0 else pv[:, up_i].max()
    rest_shift_mm = 0.0
    if args.rest_on_base:
        rv = np.asarray(recon.vertices)[:, up_i]
        rest_shift_mm = float(parent_bottom - (rv.min() if up_sign > 0 else rv.max()))
        shift = np.zeros(3)
        shift[up_i] = rest_shift_mm
        recon.translate(shift)
        print(f"  --rest-on-base: moved the reconstruction {rest_shift_mm:+.3f} mm along {args.parent_up}")
    ref_h = parent_bottom + up_sign * REF_SLICE_MM
    ref_p = base_width(parent, args.parent_up, ref_h)
    ref_r = base_width(recon, args.parent_up, ref_h)
    print(f"  base width ({REF_SLICE_MM:g} mm up): parent {ref_p:.3f} mm, recon {ref_r:.3f} mm (fit scale)")
    if args.scale_from == "base":
        # Scale about the parent's base center on its bottom plane, so the part grows/shrinks upward
        # from the base; the section then shifts a little, so repeat until the widths agree.
        anchor = (pv.min(0) + pv.max(0)) / 2
        anchor[up_i] = parent_bottom
        for _ in range(5):
            if not np.isfinite(ref_r) or abs(ref_p / ref_r - 1) < 1e-5:
                break
            recon.scale(ref_p / ref_r, center=anchor)
            scale *= ref_p / ref_r
            ref_r = base_width(recon, args.parent_up, ref_h)
        if not np.isfinite(ref_r):
            raise SystemExit("--scale-from base: the base section missed the reconstruction")
        print(f"  --scale-from base: scale x{fit_scale:.4g} -> x{scale:.4g} ({100 * (scale / fit_scale - 1):+.2f}%), "
              f"recon base width now {ref_r:.3f} mm")
    o3d.io.write_triangle_mesh(str(out_dir / f"{stem}_aligned.stl"), recon.compute_triangle_normals())
    ps, rs = raycast_scene(parent), raycast_scene(recon)

    pitch = args.voxel_um / UM
    print(f"Voxelizing both solids ({args.voxel_um:.0f} um voxels) for IoU ...")
    t0 = time.time()
    centers, shape, pitch = make_grid(parent, recon, pitch)
    in_p, in_r = occupancy(ps, centers), occupancy(rs, centers)
    recon_vol_raw = int(in_r.sum())
    filled = args.fill_cavities == "always" or (
        args.fill_cavities == "auto" and recon_vol_raw < AUTO_FILL_BELOW * in_p.sum())
    if filled:
        in_r = fill_cavities(in_r, rs, centers, shape, pitch, args.parent_up)
        print(f"  --fill-cavities {args.fill_cavities}: reconstruction {recon_vol_raw:,} -> {int(in_r.sum()):,} voxels "
              f"(parent {int(in_p.sum()):,})")
    elif args.fill_cavities == "auto":
        print(f"  --fill-cavities auto: not filled (reconstruction {recon_vol_raw:,} voxels, parent {int(in_p.sum()):,})")
    del centers
    missing, extra, both = in_p & ~in_r, in_r & ~in_p, in_p & in_r
    n_union = int((in_p | in_r).sum())
    print(f"  grid {shape}: {both.sum():,} matched, {missing.sum():,} missing, {extra.sum():,} extra  "
          f"({time.time() - t0:.1f}s)")
    if in_p.sum() == 0:
        raise SystemExit("Parent voxelized to zero volume -- is the parent STL a closed solid?")

    print(f"Measuring the DFT on {DFT_POINTS:,} surface samples per mesh ...")
    t0 = time.time()
    p_pts, p_nrm = _surface_samples(parent, DFT_POINTS)
    r_pts, r_nrm = _surface_samples(recon, DFT_POINTS)
    eps = 1e-3 * float(np.ptp(np.vstack([p_pts, r_pts]), 0).max())
    p_ext, r_ext = exterior_mask(ps, p_pts, eps), exterior_mask(rs, r_pts, eps)
    p_d, r_d = surface_distance(rs, p_pts) * UM, surface_distance(ps, r_pts) * UM
    body = np.concatenate([p_d[p_ext], r_d[r_ext]])
    print(f"  exterior: {100 * p_ext.mean():.1f}% of parent samples, {100 * r_ext.mean():.1f}% of recon samples; "
          f"whole-body DFT mean {body.mean():.0f} um  ({time.time() - t0:.0f}s)")

    photo_cam, cam_metrics, p_vis, r_vis, seen = None, {}, None, None, None
    if args.input_mask:
        from PIL import Image
        print("Locating the photo's camera (silhouette match) and the surfaces it saw ...")
        t0 = time.time()
        front_az = None
        if not args.no_register:
            f = transform[:3, :3] @ np.asarray(AXES[args.recon_front], dtype=float)
            front_az = float(np.degrees(np.arctan2(f[1], f[0])) % 360)
        alpha = np.asarray(Image.open(args.input_mask).convert("RGBA"))[..., 3] > 127
        photo_cam = estimate_photo_camera(parent, alpha, front_az)
        p_vis = visible_from(ps, p_pts, photo_cam["eye"], eps) & p_ext
        r_vis = visible_from(rs, r_pts, photo_cam["eye"], eps) & r_ext
        seen = np.concatenate([p_d[p_vis], r_d[r_vis]])
        unseen = np.concatenate([p_d[p_ext & ~p_vis], r_d[r_ext & ~r_vis]])
        print(f"  camera az {photo_cam['az']:.0f} deg, el {photo_cam['el']:.0f} deg, roll {photo_cam['roll']:.0f} deg, "
              f"distance {photo_cam['dist_radii']:.2g} radii "
              f"(IoU {photo_cam['iou']:.3f}; mirror az {photo_cam['mirror_az']:.0f} IoU {photo_cam['mirror_iou']:.3f}; "
              f"recon front az {front_az if front_az is None else round(front_az)})  ({time.time() - t0:.0f}s)")
        print(f"  seen: {100 * p_vis.mean():.0f}% of parent area, {100 * r_vis.mean():.0f}% of recon area; "
              f"DFT mean {seen.mean():.0f} um (not seen {unseen.mean():.0f} um)")
        cam_metrics = {
            "photo_mask": str(args.input_mask),
            "photo_cam_az_deg": photo_cam["az"],
            "photo_cam_el_deg": photo_cam["el"],
            "photo_cam_roll_deg": photo_cam["roll"],
            "photo_cam_dist_radii": photo_cam["dist_radii"],
            "photo_silhouette_iou": photo_cam["iou"],
            "photo_mirror_az_deg": photo_cam["mirror_az"],
            "photo_mirror_iou": photo_cam["mirror_iou"],
            "recon_front_az_deg": front_az,
            "seen_area_pct_parent": 100 * float(p_vis.mean()),
            "seen_area_pct_recon": 100 * float(r_vis.mean()),
            **dft_stats("dft_seen", seen),
            "dft_seen_parent_to_recon_mean_um": float(p_d[p_vis].mean()),
            "dft_seen_recon_to_parent_mean_um": float(r_d[r_vis].mean()),
            **dft_stats("dft_unseen", unseen),
        }

    rv_up = np.asarray(recon.vertices)[:, up_i]
    h_p, h_r = float(np.ptp(pv[:, up_i])), float(np.ptp(rv_up))
    voxel_vol = pitch ** 3
    vmax = args.color_limit_um
    metrics = {
        "parent": args.parent.name,
        "reconstruction": str(args.reconstruction),
        "input_image": str(args.input_image) if args.input_image else "",
        "units": "lengths in um (parent STL taken as mm), volumes in mm^3",
        "distance_metric": DISTANCE_METRIC,
        # mesh fidelity (reconstruction after load_mesh's duplicate/degenerate cleanup; never decimated)
        **mesh_fidelity(parent, "parent"),
        **mesh_fidelity(recon, "recon"),
        # DFT = difference from target: point-to-surface distance of exterior surface samples, both meshes pooled
        "dft_samples_per_mesh": DFT_POINTS,
        "exterior_area_pct_parent": 100 * float(p_ext.mean()),
        "exterior_area_pct_recon": 100 * float(r_ext.mean()),
        **dft_stats("dft_body", body),
        "dft_body_parent_to_recon_mean_um": float(p_d[p_ext].mean()),
        "dft_body_recon_to_parent_mean_um": float(r_d[r_ext].mean()),
        **cam_metrics,
        "voxel_um": pitch * UM,
        "grid_shape": "x".join(map(str, shape)),
        "voxel_iou": both.sum() / max(n_union, 1),
        "voxel_dice": 2 * both.sum() / max(in_p.sum() + in_r.sum(), 1),
        "parent_vol_mm3": in_p.sum() * voxel_vol,
        "recon_vol_mm3": in_r.sum() * voxel_vol,
        "missing_vol_pct": 100 * missing.sum() / in_p.sum(),
        "extra_vol_pct": 100 * extra.sum() / in_p.sum(),
        "ref_length": f"base width: long side of the footprint's minimum-area rectangle, MeshLab section "
                      f"{REF_SLICE_MM:g} mm above the parent's bottom",
        "ref_base_width_parent_mm": ref_p,
        "ref_base_width_recon_mm": ref_r,
        # Height check: overall extent along --parent-up (bounding box, as MeshLab reports it)
        "height_parent_mm": h_p,
        "height_recon_mm": h_r,
        "height_error_mm": h_r - h_p,
        "height_error_pct": 100 * (h_r / h_p - 1),
        "recon_bottom_mm": float(rv_up.min()),
        "recon_top_mm": float(rv_up.max()),
        "dft_body_mean_pct_ref": 100 * float(body.mean()) / UM / ref_p,
        "color_limit_um": vmax,
        "registration_fitness": fitness,
        "registration_rmse_um": rmse * UM,
        "scale_from": args.scale_from,
        "registration_scale_fit": fit_scale,
        "registration_scale": scale,  # final recon units -> mm (= fit unless --scale-from base)
        "registration_mode": "none" if args.no_register else (
            "free" if args.recon_up == "free" else f"upright ({args.recon_up}->{args.parent_up})"),
        "registration_tilt_deg": tilt,
        "fill_cavities": filled,
        "fill_cavities_mode": args.fill_cavities,
        "rest_on_base": args.rest_on_base,
        "rest_shift_mm": rest_shift_mm,
        "recon_vol_before_fill_mm3": recon_vol_raw * voxel_vol,
        "seed": args.seed,
    }
    pd.DataFrame([metrics]).to_csv(out_dir / f"{stem}_metrics.csv", index=False)
    if photo_cam is not None:
        save_photo_camera(out_dir, stem, args.input_mask, photo_cam, view_dir(photo_cam["az"], photo_cam["el"]))
    no_vis = np.zeros(len(p_pts), bool)
    np.savez_compressed(out_dir / f"{stem}_dft_samples.npz", points=np.vstack([p_pts, r_pts]),
                        dft_um=np.concatenate([p_d, r_d]),
                        mesh=np.r_[np.zeros(len(p_pts), np.int8), np.ones(len(r_pts), np.int8)],
                        mesh_names=np.array(["parent", "reconstruction"]), exterior=np.concatenate([p_ext, r_ext]),
                        seen=np.concatenate([p_vis, r_vis]) if p_vis is not None else np.r_[no_vis, no_vis],
                        camera_position=photo_cam["eye"] if photo_cam is not None else np.full(3, np.nan))
    m_pts, m_nrm = np.vstack([p_pts[p_ext], r_pts[r_ext]]), np.vstack([p_nrm[p_ext], r_nrm[r_ext]])
    m_vis = None if p_vis is None else np.concatenate([p_vis[p_ext], r_vis[r_ext]])
    pcd = o3d.geometry.PointCloud(o3d.utility.Vector3dVector(m_pts))
    pcd.colors = o3d.utility.Vector3dVector(color_of(body, vmax))
    o3d.io.write_point_cloud(str(out_dir / f"{stem}_dft_surfaces.ply"), pcd)

    print("Coloring parent surface by DFT ...")
    parent_heatmap(parent, rs, pitch, vmax).export(out_dir / f"{stem}_parent_heatmap.glb")

    print("Rendering DFT map ...")
    notes = (", cavities filled" if filled else "") + (
        ", scaled by base width" if args.scale_from == "base" else "") + (
        ", resting on base" if args.rest_on_base else "")
    seen_txt = f"   seen in photo {metrics['dft_seen_mean_um']:.0f} µm" if seen is not None else ""
    title = (f"DFT -- {args.parent.stem} (parent STL) vs. {stem.split('_vs_')[0]} (reconstruction{notes})\n"
             f"whole-body DFT mean {metrics['dft_body_mean_um']:.0f} µm{seen_txt}   IoU {metrics['voxel_iou']:.3f} "
             f"({args.voxel_um:.0f} µm voxels)   height {metrics['height_error_mm']:+.2f} mm "
             f"({metrics['height_error_pct']:+.1f}%)")
    input_img = load_input_image(args.input_image)
    input_label = args.input_label or (f"Input photo ({args.input_image.name})" if args.input_image else "")
    render_figure(m_pts, m_nrm, body, m_vis, body, seen, vmax, metrics, title, out_dir / f"{stem}_dft_map.png",
                  input_img, input_label)

    # DFT vs height: horizontal slices above the base, seen-in-photo and whole body
    z_all = up_sign * (np.concatenate([p_pts[:, up_i], r_pts[:, up_i]]) - parent_bottom)
    d_all, ext_all = np.concatenate([p_d, r_d]), np.concatenate([p_ext, r_ext])
    top = max(h_p, h_r)
    prof_body = dft_height_profile(z_all, d_all, ext_all, top)
    prof_seen = None if p_vis is None else dft_height_profile(z_all, d_all, np.concatenate([p_vis, r_vis]), top)
    prof = prof_body.rename(columns={"n_samples": "body_n", "dft_mean_um": "body_dft_mean_um",
                                     "dft_rms_um": "body_dft_rms_um"})
    if prof_seen is not None:
        prof = prof.join(prof_seen.drop(columns="z_mid_mm").rename(columns={
            "n_samples": "seen_n", "dft_mean_um": "seen_dft_mean_um", "dft_rms_um": "seen_dft_rms_um"}))
    prof.insert(0, "model", args.model_label)
    prof.insert(1, "image", stem.split("_vs_")[0])
    prof.to_csv(out_dir / f"{stem}_dft_vs_height.csv", index=False)
    plot_dft_vs_height(prof_seen, prof_body, args.model_label,
                       f"DFT vs. height -- {stem.split('_vs_')[0]} ({args.parent.stem})",
                       out_dir / f"{stem}_dft_vs_height.png", h_p, h_r)

    if not args.no_video:
        print(f"Rendering orbit video ({args.video_frames} frames) ...")
        t0 = time.time()
        m = metrics
        cam_notes = [] if photo_cam is None else [
            f"camera az {photo_cam['az']:.0f}°, el {photo_cam['el']:.0f}°, roll {photo_cam['roll']:.0f}°",
            f"silhouette IoU {photo_cam['iou']:.3f}"]
        notes = ([cam_notes] if input_img is not None else []) + [
            ["bright = seen in the photo", "faded = not seen"] if photo_cam is not None else [],
            [f"scale ×{m['registration_scale']:.4g}" + (f" (base width {m['ref_base_width_parent_mm']:.2f} mm)"
                                                       if args.scale_from == "base" else " (best fit)"),
             f"height {m['height_recon_mm']:.2f} vs {m['height_parent_mm']:.2f} mm",
             f"height error {m['height_error_mm']:+.2f} mm ({m['height_error_pct']:+.1f}%)"],
            [f"Whole body: mean {m['dft_body_mean_um']:.0f} µm, rms {m['dft_body_rms_um']:.0f} µm"]
            + ([f"Seen ({m['seen_area_pct_parent']:.0f}%): mean {m['dft_seen_mean_um']:.0f} µm, rms "
                f"{m['dft_seen_rms_um']:.0f} µm", f"Not seen: mean {m['dft_unseen_mean_um']:.0f} µm"]
               if seen is not None else [])
            + [f"IoU {m['voxel_iou']:.3f} ({args.voxel_um:.0f} µm voxels)"],
        ]
        render_orbit_video((p_pts, p_nrm, p_vis), (r_pts, r_nrm, r_vis), (m_pts, m_nrm, body, m_vis), vmax, pitch,
                           title.split("\n")[0], out_dir / f"{stem}_orbit.mp4", n_frames=args.video_frames,
                           fps=args.video_fps, notes=tuple(notes), input_img=input_img, input_label=input_label,
                           photo_cam=photo_cam)
        print(f"  {time.time() - t0:.0f}s")

    for k in ("dft_body_mean_um", "dft_seen_mean_um", "dft_unseen_mean_um", "voxel_iou", "voxel_dice",
              "height_error_mm", "height_error_pct"):
        if k in metrics:
            print(f"  {k}: {metrics[k]:.4g}")
    print(f"Wrote {stem}_* to {out_dir}")


if __name__ == "__main__":
    main()
