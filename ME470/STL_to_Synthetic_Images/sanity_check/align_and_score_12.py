#!/usr/bin/env python3
from __future__ import annotations

import argparse
import copy
import math
import time
from pathlib import Path
from typing import Dict, Optional, Tuple

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg
from matplotlib.patches import Patch
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
from matplotlib.backends.backend_agg import FigureCanvasAgg
from matplotlib.colors import LinearSegmentedColormap, TwoSlopeNorm

import numpy as np
import open3d as o3d
import pandas as pd
import trimesh
from scipy.spatial import cKDTree
from scipy.optimize import minimize
from scipy.ndimage import distance_transform_edt, binary_dilation, binary_erosion

# ── tunables ─────────
DIM_PCTL = (0.5, 99.5)
N_SHELL_SAMPLES = 50_000
REG_N_POINTS = 30_000
REG_SCREEN_KEEP = 6
MIN_POLISH_SCALE, MAX_POLISH_SCALE = 0.83, 1.20

# ── figure style ─────────
GT_COLOR = "#00BFFF"        
TEST_COLOR = "#FF3366"     
EDGE_COLOR = "#444444"     
FACE_ALPHA = 0.35          
EDGE_LINEWIDTH = 0.1
PLOT_MAX_TRIS = 60_000  
PANEL_TITLE_FONTSIZE = 16
LEGEND_FONTSIZE = 16
SUPTITLE_FONTSIZE = 15


# ── mesh loading ─────────────────────────────────────────────────────────────
def load_clean(path: Path) -> o3d.geometry.TriangleMesh:
    m = o3d.io.read_triangle_mesh(str(path))
    m.remove_duplicated_vertices()
    m.remove_duplicated_triangles()
    m.remove_degenerate_triangles()
    m.remove_unreferenced_vertices()
    return m


def to_trimesh(m_o3d: o3d.geometry.TriangleMesh) -> trimesh.Trimesh:
    return trimesh.Trimesh(
        vertices=np.asarray(m_o3d.vertices),
        faces=np.asarray(m_o3d.triangles),
        process=False,
    )


# ── view auto-alignment (Seeded Search with Strict Z-Axis Upright Projection) ──
def _decimated_triangles(mesh: o3d.geometry.TriangleMesh, max_tris: int = PLOT_MAX_TRIS) -> np.ndarray:
    m = mesh
    if len(m.triangles) > max_tris:
        m = m.simplify_quadric_decimation(target_number_of_triangles=max_tris)
        m.remove_unreferenced_vertices()
    verts = np.asarray(m.vertices)
    tris = np.asarray(m.triangles)
    return verts[tris]


def _bounds(*tri_arrays: np.ndarray) -> Tuple[np.ndarray, float]:
    all_pts = np.concatenate([t.reshape(-1, 3) for t in tri_arrays], axis=0)
    center = (all_pts.max(0) + all_pts.min(0)) / 2.0
    half_range = float((all_pts.max(0) - all_pts.min(0)).max()) / 2.0 * 1.05
    return center, half_range


def _set_panel_bounds(ax, center: np.ndarray, half_range: float) -> None:
    ax.set_xlim(center[0] - half_range, center[0] + half_range)
    ax.set_ylim(center[1] - half_range, center[1] + half_range)
    ax.set_zlim(center[2] - half_range, center[2] + half_range)
    ax.set_box_aspect((1, 1, 1))
    ax.set_axis_off()


def _resize_and_pad_mask(mask: np.ndarray, target_dim: int = 96) -> np.ndarray:
    h, w = mask.shape
    if h == 0 or w == 0:
        return np.zeros((target_dim, target_dim), dtype=bool)
    scale = (target_dim - 4) / max(h, w)
    nh, nw = max(1, int(round(h * scale))), max(1, int(round(w * scale)))
    
    y_idx = np.clip(np.round(np.linspace(0, h - 1, nh)).astype(int), 0, h - 1)
    x_idx = np.clip(np.round(np.linspace(0, w - 1, nw)).astype(int), 0, w - 1)
    scaled = mask[np.ix_(y_idx, x_idx)]
    
    padded = np.zeros((target_dim, target_dim), dtype=bool)
    y_off = (target_dim - nh) // 2
    x_off = (target_dim - nw) // 2
    padded[y_off:y_off + nh, x_off:x_off + nw] = scaled
    return padded


def find_best_view(
    mesh: o3d.geometry.TriangleMesh, 
    img_path: Path,
    init_elev: Optional[float] = None,
    init_azim: Optional[float] = None,
    search_radius: float = 6.0
) -> Tuple[float, float]:
    fallback_elev = 45.0
    fallback_azim = 45.0

    if not img_path.exists():
        return (init_elev if init_elev is not None else fallback_elev), (init_azim if init_azim is not None else fallback_azim)

    try:
        img = mpimg.imread(str(img_path))
        if img.ndim >= 3:
            img = img[..., :3].mean(axis=2)
        
        corners = [img[0,0], img[0,-1], img[-1,0], img[-1,-1]]
        if np.median(corners) > 0.5:
            mask_ref = img < 0.95
        else:
            mask_ref = img > 0.05
            
        if mask_ref.sum() == 0:
            return (init_elev if init_elev is not None else fallback_elev), (init_azim if init_azim is not None else fallback_azim)
            
        rows = np.any(mask_ref, axis=1)
        cols = np.any(mask_ref, axis=0)
        ymin, ymax = np.where(rows)[0][[0, -1]]
        xmin, xmax = np.where(cols)[0][[0, -1]]
        mask_ref_cropped = mask_ref[ymin:ymax+1, xmin:xmax+1]
        
        edge_ref = binary_dilation(mask_ref_cropped) ^ binary_erosion(mask_ref_cropped)
        dt_ref = distance_transform_edt(~edge_ref)

        target_dim = 96
        mask_ref_small = _resize_and_pad_mask(mask_ref_cropped, target_dim)
        
        h_d, w_d = dt_ref.shape
        d_scale = (target_dim - 4) / max(h_d, w_d)
        ndh, ndw = max(1, int(round(h_d * d_scale))), max(1, int(round(w_d * d_scale)))
        dy_idx = np.clip(np.round(np.linspace(0, h_d - 1, ndh)).astype(int), 0, h_d - 1)
        dx_idx = np.clip(np.round(np.linspace(0, w_d - 1, ndw)).astype(int), 0, w_d - 1)
        dt_scaled = dt_ref[np.ix_(dy_idx, dx_idx)]
        dt_ref_small = np.full((target_dim, target_dim), np.max(dt_ref) * 2.0)
        dy_off = (target_dim - ndh) // 2
        dx_off = (target_dim - ndw) // 2
        dt_ref_small[dy_off:dy_off + ndh, dx_off:dx_off + ndw] = dt_scaled

        ref_aspect = mask_ref_cropped.shape[0] / max(mask_ref_cropped.shape[1], 1)
        ref_y_center = np.where(mask_ref_small)[0].mean()

        # Extract 3D Z-extrema for explicit upright orientation locking
        mesh_verts = np.asarray(mesh.vertices)
        z_min_pt = mesh_verts[np.argmin(mesh_verts[:, 2])]
        z_max_pt = mesh_verts[np.argmax(mesh_verts[:, 2])]

        tris = _decimated_triangles(mesh, max_tris=2000)
        center, half_range = _bounds(tris)
        
        fig = plt.figure(figsize=(2.0, 2.0), dpi=50)
        canvas = FigureCanvasAgg(fig)
        ax = fig.add_subplot(111, projection='3d')
        poly = Poly3DCollection(tris, facecolor='black', edgecolor='none')
        ax.add_collection3d(poly)
        _set_panel_bounds(ax, center, half_range)

        def score_view(el, az):
            ax.view_init(elev=el, azim=az)
            canvas.draw()
            
            # Project 3D Z extrema to screen space to strictly enforce upright orientation (Base at bottom)
            proj_matrix = ax.get_proj()
            
            def project_pt(pt):
                v_homog = np.array([pt[0], pt[1], pt[2], 1.0])
                res = proj_matrix @ v_homog
                if res[3] != 0:
                    res /= res[3]
                # Map NDC to pixel coordinates
                px = (res[0] + 1.0) * 0.5 * target_dim
                py = (1.0 - res[1]) * 0.5 * target_dim # Invert Y so 0 is top
                return px, py

            p_min = project_pt(z_min_pt) # Base of building
            p_max = project_pt(z_max_pt) # Spire/Roof of building

            # Heavy penalty if base projects above the top (upside-down state)
            orientation_penalty = 0.0
            if p_min[1] < p_max[1]:
                orientation_penalty = 500.0 + abs(p_min[1] - p_max[1]) * 10.0

            rendered = np.asarray(canvas.buffer_rgba())[..., 0] 
            mask_rend = rendered < 250
            if mask_rend.sum() == 0: 
                return 1e6
                
            r_rows = np.any(mask_rend, axis=1)
            r_cols = np.any(mask_rend, axis=0)
            if not np.any(r_rows) or not np.any(r_cols): 
                return 1e6
                
            r_ymin, r_ymax = np.where(r_rows)[0][[0, -1]]
            r_xmin, r_xmax = np.where(r_cols)[0][[0, -1]]
            mask_rend_cropped = mask_rend[r_ymin:r_ymax+1, r_xmin:r_xmax+1]
            
            edge_rend = binary_dilation(mask_rend_cropped) ^ binary_erosion(mask_rend_cropped)
            
            mask_rend_resized = _resize_and_pad_mask(mask_rend_cropped, target_dim)
            edge_rend_resized = _resize_and_pad_mask(edge_rend, target_dim)
            
            if edge_rend_resized.sum() == 0:
                return 1e6
                
            chamfer_cost = np.mean(dt_ref_small[edge_rend_resized])
            intersection = np.logical_and(mask_ref_small, mask_rend_resized).sum()
            union = np.logical_or(mask_ref_small, mask_rend_resized).sum()
            iou = intersection / union if union > 0 else 0.0
            
            rend_aspect = mask_rend_cropped.shape[0] / max(mask_rend_cropped.shape[1], 1)
            aspect_penalty = abs(ref_aspect - rend_aspect)

            rend_y_center = np.where(mask_rend_resized)[0].mean()
            com_penalty = abs(ref_y_center - rend_y_center)
            
            return chamfer_cost - (12.0 * iou) + (20.0 * aspect_penalty) + (15.0 * com_penalty) + orientation_penalty

        def loss_fn(x):
            el, az = x
            el_clamped = max(10.0, min(80.0, float(el)))
            az_wrapped = float(az) % 360.0
            return score_view(el_clamped, az_wrapped)

        if init_elev is not None and init_azim is not None:
            print(f"  Auto-aligning 3D view (Isotropic upright-constrained search near elev={init_elev:.1f}°, azim={init_azim:.1f}°)...")
            el_min = max(10.0, init_elev - search_radius)
            el_max = min(80.0, init_elev + search_radius)
            el_range = np.arange(el_min, el_max + 0.5, 1.0)
            az_range = np.arange(init_azim - search_radius, init_azim + search_radius + 0.5, 1.0)

            grid_results = [(score_view(el, az), float(el), float(az)) for el in el_range for az in az_range]
            grid_results.sort(key=lambda x: x[0])
            best_start_el, best_start_az = grid_results[0][1], grid_results[0][2]

            res = minimize(
                loss_fn, 
                x0=[best_start_el, best_start_az], 
                method='Nelder-Mead',
                options={'xatol': 0.05, 'fatol': 0.0005, 'maxiter': 60}
            )
            plt.close(fig)
            return max(10.0, min(80.0, float(res.x[0]))), float(res.x[1]) % 360.0

        print("  Auto-aligning 3D view (Multi-Start Distance Transform Matching)...")
        grid_results = []
        for el in np.arange(15, 76, 10):
            for az in np.arange(0, 360, 10):
                cost = score_view(el, az)
                grid_results.append((cost, float(el), float(az)))
        
        grid_results.sort(key=lambda x: x[0])
        top_candidates = []
        for cost, el, az in grid_results:
            if all(abs(az - c[2]) > 20.0 or abs(el - c[1]) > 15.0 for c in top_candidates):
                top_candidates.append((cost, el, az))
            if len(top_candidates) >= 3:
                break

        if not top_candidates:
            top_candidates = [(grid_results[0][0], grid_results[0][1], grid_results[0][2])]

        best_overall_cost = float('inf')
        best_view = (fallback_elev, fallback_azim)

        for _, init_el, init_az in top_candidates:
            res = minimize(
                loss_fn, 
                x0=[init_el, init_az], 
                method='Nelder-Mead',
                options={'xatol': 0.2, 'fatol': 0.005, 'maxiter': 60}
            )
            if res.fun < best_overall_cost:
                best_overall_cost = res.fun
                best_view = (max(10.0, min(80.0, float(res.x[0]))), float(res.x[1]) % 360.0)
                    
        plt.close(fig)
        return best_view[0], best_view[1]
        
    except Exception:
        return (init_elev if init_elev is not None else fallback_elev), (init_azim if init_azim is not None else fallback_azim)


# ── registration ─────────────────────────────────────────────────────────────
def _fpfh(pcd: o3d.geometry.PointCloud, voxel: float):
    down = pcd.voxel_down_sample(voxel)
    down.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2.0, max_nn=30))
    fpfh = o3d.pipelines.registration.compute_fpfh_feature(
        down, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5.0, max_nn=100)
    )
    return down, fpfh


def _pca_axes(points: np.ndarray) -> np.ndarray:
    cov = np.cov(points.T)
    eigvals, eigvecs = np.linalg.eigh(cov)
    order = np.argsort(eigvals)[::-1]
    return eigvecs[:, order]


def _icp_rigid(source, target, threshold, init, max_iter=60):
    return o3d.pipelines.registration.registration_icp(
        source, target, threshold, init,
        o3d.pipelines.registration.TransformationEstimationPointToPoint(with_scaling=False),
        o3d.pipelines.registration.ICPConvergenceCriteria(
            relative_fitness=1e-7, relative_rmse=1e-7, max_iteration=max_iter
        ),
    )


def _multiscale_icp_rigid(source, target, voxel, init):
    transform = init
    result = None
    for mult in (8.0, 4.0, 2.0, 1.0, 0.5):
        result = _icp_rigid(source, target, voxel * mult, transform)
        transform = result.transformation
    return result


def _transform_scale(transform: np.ndarray) -> float:
    return float(np.cbrt(max(np.linalg.det(transform[:3, :3]), 1e-30)))


def _umeyama_scale(test_pcd, ref_pcd, transform, thresh) -> float:
    reg = o3d.pipelines.registration
    aligned = o3d.geometry.PointCloud(test_pcd)
    aligned.transform(transform)
    ev = reg.evaluate_registration(aligned, ref_pcd, thresh, np.eye(4))
    corr = np.asarray(ev.correspondence_set)
    if len(corr) < 50:
        return 1.0
    sp = np.asarray(aligned.points)[corr[:, 0]]
    tp = np.asarray(ref_pcd.points)[corr[:, 1]]
    ss = float(np.sum((sp - sp.mean(axis=0)) ** 2))
    st = float(np.sum((tp - tp.mean(axis=0)) ** 2))
    if ss < 1e-9:
        return 1.0
    return float(np.sqrt(st / ss))


def _symmetric_fitness(test_pcd, ref_pcd, transform, thresh) -> float:
    reg = o3d.pipelines.registration
    fwd = reg.evaluate_registration(test_pcd, ref_pcd, thresh, transform).fitness
    aligned = o3d.geometry.PointCloud(test_pcd)
    aligned.transform(transform)
    bwd = reg.evaluate_registration(ref_pcd, aligned, thresh, np.eye(4)).fitness
    return min(fwd, bwd)


def _pca_candidate_rotations(ref_pts: np.ndarray, test_pts: np.ndarray) -> list:
    Vr = _pca_axes(ref_pts)
    Vt = _pca_axes(test_pts)
    orderings = [Vt, Vt[:, [0, 2, 1]]]
    signs = [
        (1, 1, 1), (-1, 1, 1), (1, -1, 1), (1, 1, -1),
        (-1, -1, 1), (-1, 1, -1), (1, -1, -1), (-1, -1, -1),
    ]
    candidates = []
    for Vt_o in orderings:
        for s in signs:
            Vt_signed = Vt_o @ np.diag(s)
            R = Vr @ Vt_signed.T
            if np.linalg.det(R) > 0:
                candidates.append(R)
    return candidates


def _grid_candidate_rotations(steps: int = 4) -> list:
    angles = np.linspace(0, 2 * math.pi, steps, endpoint=False)
    candidates = []
    for rx in angles:
        for ry in angles:
            for rz in angles:
                Rx = o3d.geometry.get_rotation_matrix_from_xyz((rx, 0, 0))
                Ry = o3d.geometry.get_rotation_matrix_from_xyz((0, ry, 0))
                Rz = o3d.geometry.get_rotation_matrix_from_xyz((0, 0, rz))
                candidates.append(Rz @ Ry @ Rx)
    return candidates


def register_to_reference(
    ref_mesh: o3d.geometry.TriangleMesh,
    test_mesh: o3d.geometry.TriangleMesh,
    n_points: int = REG_N_POINTS,
    n_ransac_trials: int = 3,
) -> Tuple[np.ndarray, float, float, float]:
    ref_pcd = ref_mesh.sample_points_uniformly(n_points)
    test_pcd = test_mesh.sample_points_uniformly(n_points)

    ref_center = np.median(np.asarray(ref_pcd.points), axis=0)
    test_center = np.median(np.asarray(test_pcd.points), axis=0)
    ref_pcd.translate(-ref_center)
    test_pcd.translate(-test_center)

    ref_pts = np.asarray(ref_pcd.points)
    test_pts = np.asarray(test_pcd.points)
    ref_scale0 = float(np.sqrt(np.mean(np.sum(ref_pts ** 2, axis=1))))
    test_scale0 = float(np.sqrt(np.mean(np.sum(test_pts ** 2, axis=1))))
    pre_scale = ref_scale0 / max(test_scale0, 1e-12)
    test_pcd.scale(pre_scale, center=(0.0, 0.0, 0.0))
    test_pts = np.asarray(test_pcd.points)

    voxel = max(ref_scale0 / 40.0, 1e-6)

    init_rotations = _pca_candidate_rotations(ref_pts, test_pts)
    init_rotations.extend(_grid_candidate_rotations(steps=4))

    ref_down, ref_fpfh = _fpfh(ref_pcd, voxel)
    test_down, test_fpfh = _fpfh(test_pcd, voxel)
    
    fgr_result = o3d.pipelines.registration.registration_fgr_based_on_feature_matching(
        test_down, ref_down, test_fpfh, ref_fpfh,
        o3d.pipelines.registration.FastGlobalRegistrationOption(
            maximum_correspondence_distance=voxel * 2.0
        )
    )
    init_rotations.append(fgr_result.transformation[:3, :3])

    for _ in range(n_ransac_trials):
        result = o3d.pipelines.registration.registration_ransac_based_on_feature_matching(
            test_down, ref_down, test_fpfh, ref_fpfh,
            mutual_filter=True,
            max_correspondence_distance=voxel * 1.5,
            estimation_method=o3d.pipelines.registration.TransformationEstimationPointToPoint(False),
            ransac_n=4,
            checkers=[
                o3d.pipelines.registration.CorrespondenceCheckerBasedOnEdgeLength(0.9),
                o3d.pipelines.registration.CorrespondenceCheckerBasedOnDistance(voxel * 1.5),
            ],
            criteria=o3d.pipelines.registration.RANSACConvergenceCriteria(100_000, 0.999),
        )
        init_rotations.append(result.transformation[:3, :3])

    sym_thresh = voxel * 2.0

    screened = []
    for R in init_rotations:
        init = np.eye(4)
        init[:3, :3] = R
        coarse = _icp_rigid(test_pcd, ref_pcd, voxel * 8.0, init, max_iter=20)
        s = _symmetric_fitness(test_pcd, ref_pcd, coarse.transformation, sym_thresh)
        screened.append((s, coarse.transformation))
    if not screened:
        screened = [(0.0, np.eye(4))]
    screened.sort(key=lambda t: -t[0])

    best_T = np.eye(4)
    best_score = -1.0
    for _, coarse_T in screened[:REG_SCREEN_KEEP]:
        icp = _multiscale_icp_rigid(test_pcd, ref_pcd, voxel, coarse_T)
        s = _symmetric_fitness(test_pcd, ref_pcd, icp.transformation, sym_thresh)
        if s > best_score:
            best_score, best_T = s, icp.transformation

    scale_polish = _umeyama_scale(test_pcd, ref_pcd, best_T, sym_thresh)
    scale_polish = min(max(scale_polish, MIN_POLISH_SCALE), MAX_POLISH_SCALE)
    polished_T = best_T.copy()
    polished_T[:3, :3] *= scale_polish
    score_polished = _symmetric_fitness(test_pcd, ref_pcd, polished_T, sym_thresh)
    if score_polished >= best_score - 0.02:
        best_T, best_score = polished_T, score_polished

    icp_scaled_transform = best_T

    T_center_test = np.eye(4)
    T_center_test[:3, 3] = -test_center

    T_prescale = np.eye(4)
    T_prescale[:3, :3] *= pre_scale

    T_uncenter_ref = np.eye(4)
    T_uncenter_ref[:3, 3] = ref_center

    full_transform = T_uncenter_ref @ icp_scaled_transform @ T_prescale @ T_center_test

    total_scale = pre_scale * _transform_scale(icp_scaled_transform)
    final_eval = o3d.pipelines.registration.evaluate_registration(test_pcd, ref_pcd, sym_thresh, best_T)
    return full_transform, total_scale, float(best_score), float(final_eval.inlier_rmse)


# ── volume metrics ────────────────────────────────────
def _vertex_areas(mesh: o3d.geometry.TriangleMesh) -> np.ndarray:
    v = np.asarray(mesh.vertices)
    f = np.asarray(mesh.triangles)
    tri = v[f]
    a = 0.5 * np.linalg.norm(np.cross(tri[:, 1] - tri[:, 0], tri[:, 2] - tri[:, 0]), axis=1)
    va = np.zeros(len(v))
    for k in range(3):
        np.add.at(va, f[:, k], a / 3.0)
    return va


def shell_delta_volume(ref_mesh, test_mesh, n_samples: int, seed: int = 0) -> float:
    o3d.utility.random.seed(int(seed))
    ref = o3d.geometry.TriangleMesh(ref_mesh)
    ref.compute_vertex_normals()
    rv = np.asarray(ref.vertices)
    rn = np.asarray(ref.vertex_normals)
    ra = _vertex_areas(ref)
    pts = np.asarray(test_mesh.sample_points_uniformly(n_samples).points)
    _, idx = cKDTree(pts).query(rv, k=1, workers=-1)
    delta = pts[idx] - rv
    d_n = np.einsum("ij,ij->i", delta, rn)
    return float(np.sum(d_n * ra))


def enclosed_volume(m_o3d: o3d.geometry.TriangleMesh) -> float:
    tm = to_trimesh(m_o3d)
    if not tm.is_watertight:
        tm = tm.copy()
        trimesh.repair.fill_holes(tm)
    return float(abs(tm.volume))


def safe_hull_volume(m_o3d: o3d.geometry.TriangleMesh) -> float:
    try:
        return float(to_trimesh(m_o3d).convex_hull.volume)
    except Exception:
        return float("nan")


def scene_for(mesh: o3d.geometry.TriangleMesh) -> o3d.t.geometry.RaycastingScene:
    sc = o3d.t.geometry.RaycastingScene()
    sc.add_triangles(o3d.t.geometry.TriangleMesh.from_legacy(mesh))
    return sc


def heightfield(scene, xs, ys, z_above) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    gx, gy = np.meshgrid(xs, ys, indexing="ij")
    origins = np.stack([gx.ravel(), gy.ravel(), np.full(gx.size, z_above)], axis=1)
    rays = np.concatenate([origins, np.tile([0.0, 0.0, -1.0], (len(origins), 1))], axis=1).astype(np.float32)
    ray_dict = scene.cast_rays(o3d.core.Tensor(rays))
    t_hit = ray_dict["t_hit"].numpy()
    hit = np.isfinite(t_hit)
    z_top = z_above - t_hit
    z_top[~hit] = np.nan
    return z_top, hit, ray_dict["primitive_ids"].numpy()


def robust_dims(mesh: o3d.geometry.TriangleMesh, z0: float = None):
    V = np.asarray(mesh.vertices)
    lo = np.percentile(V, DIM_PCTL[0], axis=0)
    hi = np.percentile(V, DIM_PCTL[1], axis=0)
    L = hi[0] - lo[0]
    W = hi[1] - lo[1]
    H = (hi[2] - z0) if z0 is not None else (hi[2] - lo[2])
    return float(L), float(W), float(H)


def hemi_ellipsoid_volume(L, W, H) -> float:
    return math.pi / 6.0 * L * W * H


def analyze_pair(ref: o3d.geometry.TriangleMesh, test: o3d.geometry.TriangleMesh,
                 xy_cell: float, shell_samples: int) -> dict:
    rV = np.asarray(ref.vertices)
    tV = np.asarray(test.vertices)
    z0 = float(rV[:, 2].min())

    mins = np.minimum(rV.min(0), tV.min(0))[:2] - xy_cell
    maxs = np.maximum(rV.max(0), tV.max(0))[:2] + xy_cell
    xs = np.arange(mins[0], maxs[0] + xy_cell, xy_cell)
    ys = np.arange(mins[1], maxs[1] + xy_cell, xy_cell)
    z_above = max(rV[:, 2].max(), tV[:, 2].max()) + 5.0
    cell = xy_cell * xy_cell

    ref_scene = scene_for(ref)
    zt_ref, _, _ = heightfield(ref_scene, xs, ys, z_above)
    
    test_scene = scene_for(test)
    zt_test, hit_mask, test_primitive_ids = heightfield(test_scene, xs, ys, z_above)

    h_ref = np.nan_to_num(np.clip(zt_ref - z0, 0, None))
    h_test = np.nan_to_num(np.clip(zt_test - z0, 0, None))
    
    test_scene_casting = scene_for(test)
    ref_v = np.asarray(ref.vertices)
    ref_f = np.asarray(ref.triangles)
    
    if len(ref_f) > 0:
        ref_centroids = ref_v[ref_f].mean(axis=1)
        query_tensor = o3d.core.Tensor(ref_centroids, dtype=o3d.core.Dtype.Float32)
        dft_mm = test_scene_casting.compute_signed_distance(query_tensor).numpy()
        dft_um = dft_mm * 1000.0
        
        min_um = float(np.min(dft_um))
        max_um = float(np.max(dft_um))
        mean_um = float(np.mean(dft_um))
        vals, counts = np.unique(np.round(dft_um), return_counts=True)
        mode_um = float(vals[np.argmax(counts)])
    else:
        min_um = max_um = mean_um = mode_um = 0.0

    V_ref = float(h_ref.sum() * cell)
    V_test = float(h_test.sum() * cell)
    inter = float(np.minimum(h_ref, h_test).sum() * cell)
    union = float(np.maximum(h_ref, h_test).sum() * cell)

    Lr, Wr, Hr = robust_dims(ref, z0)
    Lt, Wt, Ht = robust_dims(test, z0)
    Ve_ref = hemi_ellipsoid_volume(Lr, Wr, Hr)
    Ve_test = hemi_ellipsoid_volume(Lt, Wt, Ht)

    V_hull_ref = safe_hull_volume(ref)
    V_hull_test = safe_hull_volume(test)

    shell_dv = shell_delta_volume(ref, test, shell_samples)

    V_solid_ref = enclosed_volume(ref)
    V_solid_test = enclosed_volume(test)
    vol_dft_pct = 100.0 * abs(V_solid_test - V_solid_ref) / V_solid_ref if V_solid_ref else float("nan")

    pct_env = 100.0 * (V_test - V_ref) / V_ref if V_ref else float("nan")
    pct_hull = (
        100.0 * (V_hull_test - V_hull_ref) / V_hull_ref
        if (V_hull_ref and np.isfinite(V_hull_ref) and np.isfinite(V_hull_test)) else float("nan")
    )
    pct_ell = 100.0 * (Ve_test - Ve_ref) / Ve_ref if Ve_ref else float("nan")
    pct_shell = 100.0 * shell_dv / V_ref if V_ref else float("nan")

    metrics = {
        "env_vol_err_pct": round(pct_env, 2),
        "hull_vol_err_pct": round(pct_hull, 2),
        "ell_vol_err_pct": round(pct_ell, 2),
        "dft_shell_vol_err_pct": round(pct_shell, 2),
        "env_dice": round(2 * inter / (V_ref + V_test), 4) if (V_ref + V_test) else float("nan"),
        "env_iou": round(inter / union, 4) if union else float("nan"),
        "vol_dft_pct": round(vol_dft_pct, 2),
        "V_ref_mm3": round(V_solid_ref, 2),
        "V_test_mm3": round(V_solid_test, 2),
        "colormap_min_um": round(min_um, 2),
        "colormap_max_um": round(max_um, 2),
        "colormap_mean_um": round(mean_um, 2),
        "colormap_mode_um": round(mode_um, 2),
        "registration_fitness": None,
        "registration_rmse": None,
    }
    
    return metrics


def align_meshes_to_camera(ref_mesh: o3d.geometry.TriangleMesh, 
                           test_mesh: o3d.geometry.TriangleMesh, 
                           elev: float, azim: float) -> Tuple[o3d.geometry.TriangleMesh, o3d.geometry.TriangleMesh]:
    ref_rot = copy.deepcopy(ref_mesh)
    test_rot = copy.deepcopy(test_mesh)
    
    shared_center = ref_rot.get_center()
    
    Rz = ref_rot.get_rotation_matrix_from_xyz((0, 0, math.radians(-azim)))
    Rx = ref_rot.get_rotation_matrix_from_xyz((math.radians(elev - 90), 0, 0))
    R_combined = Rx @ Rz

    ref_rot.rotate(R_combined, center=shared_center)
    test_rot.rotate(R_combined, center=shared_center)
    
    # Direct post-rotation check: if the lowest point in camera Z-space is actually at the top, flip it
    for mesh in (ref_rot, test_rot):
        verts = np.asarray(mesh.vertices)
        # Check if the bounding box center of the lower half has higher average Z than upper half
        z_min, z_max = verts[:, 2].min(), verts[:, 2].max()
        z_mid = (z_min + z_max) / 2.0
        lower_centroid_z = verts[verts[:, 2] < z_mid, 2].mean() if np.any(verts[:, 2] < z_mid) else z_min
        upper_centroid_z = verts[verts[:, 2] >= z_mid, 2].mean() if np.any(verts[:, 2] >= z_mid) else z_max
        
        if lower_centroid_z > upper_centroid_z:
            R_flip = mesh.get_rotation_matrix_from_xyz((math.radians(180), 0, 0))
            mesh.rotate(R_flip, center=shared_center)
            
    return ref_rot, test_rot


# ── plotting helpers ───────────────────────────────
def render_single_mesh_panel(fig, gs_cell, tris: np.ndarray, color: str, title: str,
                             elev: float, azim: float, center: np.ndarray, half_range: float):
    ax = fig.add_subplot(gs_cell, projection="3d")
    ax.add_collection3d(Poly3DCollection(
        tris, facecolor=color, edgecolor=EDGE_COLOR, linewidths=EDGE_LINEWIDTH, alpha=FACE_ALPHA,
    ))
    ax.view_init(elev=elev, azim=azim)
    ax.set_title(title, fontsize=PANEL_TITLE_FONTSIZE, fontweight="bold")
    _set_panel_bounds(ax, center, half_range)


def build_composite_figure(ref: o3d.geometry.TriangleMesh, test_aligned: o3d.geometry.TriangleMesh,
                           metrics: dict, gt_name: str, test_name: str, out_path: Path, 
                           cam_elev: float, cam_azim: float, view_name: str, img_path: Path,
                           ref_height: float, raw_recon_height: float, height_diff_um: float) -> None:
    ref_tris = _decimated_triangles(ref)
    test_tris = _decimated_triangles(test_aligned)
    center, half_range = _bounds(ref_tris, test_tris)

    n_cols = 4
    fig = plt.figure(figsize=(20 / 4 * n_cols, 5.8))
    outer_gs = fig.add_gridspec(1, n_cols, width_ratios=[1] * n_cols, wspace=0.05)

    ax_img = fig.add_subplot(outer_gs[0, 0])
    if img_path.exists():
        img = mpimg.imread(str(img_path))
        if img.ndim == 2:
            ax_img.imshow(img, cmap='gray')
        else:
            ax_img.imshow(img)
    else:
        ax_img.text(0.5, 0.5, f"Image not found:\n{img_path.name}", ha='center', va='center', color='red')
    ax_img.set_title("Reference Photo", fontsize=PANEL_TITLE_FONTSIZE, fontweight="bold")
    ax_img.axis('off')

    render_single_mesh_panel(fig, outer_gs[0, 1], ref_tris, GT_COLOR, "Ground truth",
                             cam_elev, cam_azim, center, half_range)
    
    render_single_mesh_panel(fig, outer_gs[0, 2], test_tris, TEST_COLOR, "Reconstruction",
                             cam_elev, cam_azim, center, half_range)
    
    ax_cam = fig.add_subplot(outer_gs[0, 3], projection="3d")
    ax_cam.add_collection3d(Poly3DCollection(ref_tris, facecolor=GT_COLOR, edgecolor=EDGE_COLOR, linewidths=EDGE_LINEWIDTH, alpha=FACE_ALPHA))
    ax_cam.add_collection3d(Poly3DCollection(test_tris, facecolor=TEST_COLOR, edgecolor=EDGE_COLOR, linewidths=EDGE_LINEWIDTH, alpha=FACE_ALPHA))
    ax_cam.view_init(elev=cam_elev, azim=cam_azim)
    ax_cam.set_title("Camera Ref. View", fontsize=PANEL_TITLE_FONTSIZE, fontweight="bold")
    _set_panel_bounds(ax_cam, center, half_range)

    legend_handles = [
        Patch(facecolor=GT_COLOR, edgecolor=EDGE_COLOR, linewidth=0.5, label="Ground truth"),
        Patch(facecolor=TEST_COLOR, edgecolor=EDGE_COLOR, linewidth=0.5, label="Reconstruction"),
    ]
    legend = fig.legend(handles=legend_handles, loc="upper center", ncol=2, frameon=False,
                          fontsize=LEGEND_FONTSIZE, bbox_to_anchor=(0.5, 1.06))
    for text in legend.get_texts():
        text.set_fontweight("bold")

    metrics_line = (
        f"IoU={metrics['env_iou']:.4f}    Dice={metrics['env_dice']:.4f}    "
        f"env err={metrics['env_vol_err_pct']:+.2f}%    hull err={metrics['hull_vol_err_pct']:+.2f}%    "
        f"ellipsoid err={metrics['ell_vol_err_pct']:+.2f}%    shell err={metrics['dft_shell_vol_err_pct']:+.2f}%    "
        f"|dV| err={metrics['vol_dft_pct']:.2f}%"
    )
    dim_indicator_line = (
        f"Ref Height: {ref_height:.3f} mm  |  Recon Height: {raw_recon_height:.3f} mm  |  Height Diff: {height_diff_um:+.1f} μm"
    )
    fig.suptitle(
        f"STL-to-STL alignment -- {gt_name}  vs.  {test_name}\n{dim_indicator_line}\n{metrics_line}",
        y=1.18, fontsize=SUPTITLE_FONTSIZE, fontweight="bold",
    )
    
    fig.text(0.5, -0.05, f"{view_name}", ha="center", va="center", 
             fontsize=14, fontweight="bold", color="#333333")

    fig.savefig(out_path, dpi=200, bbox_inches="tight", pad_inches=0.4)
    plt.close(fig)


def build_colormap_figure(ref_mesh: o3d.geometry.TriangleMesh, test_aligned: o3d.geometry.TriangleMesh, 
                       metrics: dict, gt_name: str, test_name: str, 
                       out_path: Path, cam_elev: float, cam_azim: float, view_name: str, img_path: Path,
                       ref_height: float, raw_recon_height: float, height_diff_um: float) -> None:
    fig = plt.figure(figsize=(14, 6.6))
    gs = fig.add_gridspec(1, 2, width_ratios=[1, 1.5])
    
    ax_img = fig.add_subplot(gs[0, 0])
    if img_path.exists():
        img = mpimg.imread(str(img_path))
        if img.ndim == 2:
            ax_img.imshow(img, cmap='gray')
        else:
            ax_img.imshow(img)
    else:
        ax_img.text(0.5, 0.5, f"Image not found:\n{img_path.name}", ha='center', va='center', color='red')
    ax_img.set_title("Reference Photo", fontsize=PANEL_TITLE_FONTSIZE, fontweight="bold")
    ax_img.axis('off')

    ax_heat = fig.add_subplot(gs[0, 1], projection="3d")
    
    ref_tris = _decimated_triangles(ref_mesh)
    centroids = ref_tris.mean(axis=1)
    
    test_scene = scene_for(test_aligned)
    query_tensor = o3d.core.Tensor(centroids, dtype=o3d.core.Dtype.Float32)
    dft_all_mm = test_scene.compute_signed_distance(query_tensor).numpy()
    face_deviations = dft_all_mm * 1000.0
    
    colors = ["blue", "#a1d99b", "red"]  
    cmap = LinearSegmentedColormap.from_list("bgr_colormap", colors)
    cmap.set_bad(color="white", alpha=0)
    
    vmin_val = float(np.nanmin(face_deviations)) if not np.isnan(face_deviations).all() else -1.0
    vmax_val = float(np.nanmax(face_deviations)) if not np.isnan(face_deviations).all() else 1.0
    if vmin_val >= 0: vmin_val = -1e-5
    if vmax_val <= 0: vmax_val = 1e-5
    
    norm = TwoSlopeNorm(vcenter=0.0, vmin=vmin_val, vmax=vmax_val)
    face_colors = cmap(norm(face_deviations))
    
    poly = Poly3DCollection(ref_tris, facecolors=face_colors, edgecolor=EDGE_COLOR, linewidths=EDGE_LINEWIDTH, alpha=1.0)
    ax_heat.add_collection3d(poly)
    
    center, half_range = _bounds(ref_tris)
    _set_panel_bounds(ax_heat, center, half_range)
    ax_heat.view_init(elev=cam_elev, azim=cam_azim)
    
    sm = plt.cm.ScalarMappable(cmap=cmap, norm=norm)
    sm.set_array([])
    cbar = fig.colorbar(sm, ax=ax_heat, fraction=0.046, pad=0.04)
    cbar.set_label("True 3D Distance From Target (μm) [GT Base]", rotation=270, labelpad=15)
    
    metrics_line = (
        f"Surface Min: {metrics['colormap_min_um']:.1f} μm  |  "
        f"Surface Max: {metrics['colormap_max_um']:.1f} μm\n"
        f"Surface Mean: {metrics['colormap_mean_um']:.1f} μm  |  "
        f"Surface Mode (rounded): {metrics['colormap_mode_um']:.0f} μm"
    )
    dim_indicator_line = (
        f"Ref Height: {ref_height:.3f} mm  |  Recon Height: {raw_recon_height:.3f} mm  |  Height Diff: {height_diff_um:+.1f} μm"
    )
    fig.suptitle(
        f"3D Distance-from-Target Colormap (GT Basis): {gt_name}\n{dim_indicator_line}\n{metrics_line}", 
        fontsize=13, fontweight="bold", y=1.04
    )
    
    fig.text(0.5, 0.02, f"{view_name}", ha="center", va="center", fontsize=10, fontweight="bold", color="#333333")
    
    fig.savefig(out_path, dpi=200, bbox_inches="tight", pad_inches=0.4)
    plt.close(fig)


# ── main ────────────────────────────────────────────────────────────────────
def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--ground-truth", required=True, type=Path)
    ap.add_argument("--reconstruction", required=True, type=Path)
    ap.add_argument("--out-dir", type=Path, default=Path("."))
    ap.add_argument("--image-dir", type=Path, default=Path("SynthViews/depth"), help="Directory containing reference PNG images")
    ap.add_argument("--base-elev", type=float, default=None, help="Optional starting elevation angle (degrees)")
    ap.add_argument("--base-azim", type=float, default=None, help="Optional starting azimuth angle (degrees)")
    ap.add_argument("--search-radius", type=float, default=6.0, help="Search radius window around seeded angle (default: 6.0)")
    ap.add_argument("--reg-points", type=int, default=REG_N_POINTS)
    ap.add_argument("--shell-samples", type=int, default=N_SHELL_SAMPLES)
    args = ap.parse_args()

    args.out_dir.mkdir(parents=True, exist_ok=True)
    gt_name = args.ground_truth.stem
    test_name = args.reconstruction.stem
    
    img_filename = test_name.replace("_recon", "") + ".png"
    img_path = args.image_dir / img_filename

    print(f"Loading {args.ground_truth.name} and {args.reconstruction.name} ...")
    ref = load_clean(args.ground_truth)
    test_raw = load_clean(args.reconstruction)
    print(f"  ground truth: {len(ref.vertices):,} verts, {len(ref.triangles):,} tris")
    print(f"  reconstruction: {len(test_raw.vertices):,} verts, {len(test_raw.triangles):,} tris")

    ref_extents = ref.get_axis_aligned_bounding_box().get_extent()
    raw_extents = test_raw.get_axis_aligned_bounding_box().get_extent()
    height_error_mm = abs(raw_extents[2] - ref_extents[2])
    height_error_microns = height_error_mm * 1000.0
    raw_scale_ratio = raw_extents[2] / ref_extents[2] if ref_extents[2] > 0 else 0.0

    print("\n--- Dimensional Scale Verification (Pre-Registration) ---")
    print(f"Reference Bounding Box (Width, Depth, Height): {ref_extents}")
    print(f"Raw Reconstruction Bounding Box (Width, Depth, Height): {raw_extents}")
    print(f"Reference Height: {ref_extents[2]:.4f} mm | Raw Reconstruction Height: {raw_extents[2]:.4f} mm")
    print(f"Height Difference: {height_error_microns:.2f} um (Scale Ratio: {raw_scale_ratio:.4f})")
    if abs(1.0 - raw_scale_ratio) > 0.1:
        print("[WARNING] Significant pre-alignment scale mismatch detected (>10% deviation from reference height)!")
    else:
        print("[SUCCESS] Pre-alignment scale verification passed within acceptable tolerance.")
    print("----------------------------------------------------------\n")

    print("Registering (rigid + uniform scale) ...")
    t0 = time.time()
    transform, scale, fitness, rmse = register_to_reference(ref, test_raw, n_points=args.reg_points)
    print(f"  done in {time.time() - t0:.1f}s -- scale={scale:.4f}  fitness={fitness:.4f}  rmse={rmse:.4f}")

    test_aligned = o3d.geometry.TriangleMesh(test_raw)
    test_aligned.transform(transform)

    cam_elev, cam_azim = find_best_view(ref, img_path, init_elev=args.base_elev, init_azim=args.base_azim, search_radius=args.search_radius)
    view_name = f"Isotropic Upright-Locked Edge-Match (elev: {cam_elev:.2f}°, azim: {cam_azim:.2f}°)"

    ref_cam_view, test_cam_view = align_meshes_to_camera(ref, test_aligned, cam_elev, cam_azim)

    rv = np.asarray(ref_cam_view.vertices)
    ref_extent = rv.max(0) - rv.min(0)
    xy_cell = float(max(ref_extent[:2].max(), 1e-6) / 200.0)

    print("Computing volume-error metrics and exact 3D DFT (GT basis)...")
    t0 = time.time()
    metrics = analyze_pair(ref_cam_view, test_cam_view, xy_cell, args.shell_samples)
    metrics["registration_fitness"] = round(fitness, 4)
    metrics["registration_rmse"] = round(rmse, 6)
    print(f"  done in {time.time() - t0:.1f}s")
    
    for k, v in metrics.items():
        print(f"    {k}: {v}")

    row = {
        "ground_truth": args.ground_truth.name, 
        "reconstruction": args.reconstruction.name,
        "ref_height_mm": round(ref_extents[2], 4),
        "raw_recon_height_mm": round(raw_extents[2], 4),
        "raw_height_diff_um": round(height_error_microns, 2),
        "raw_scale_ratio": round(raw_scale_ratio, 4)
    }
    row.update(metrics)
    df = pd.DataFrame([row])
    csv_path = args.out_dir / f"{test_name}_vs_{gt_name}_volume_error.csv"
    df.to_csv(csv_path, index=False)
    print(f"Wrote {csv_path}")

    print("Rendering composite alignment figure ...")
    fig_path = args.out_dir / f"{test_name}_vs_{gt_name}_alignment.png"
    build_composite_figure(ref, test_aligned, metrics, gt_name, test_name, fig_path, cam_elev, cam_azim, view_name, img_path, ref_extents[2], raw_extents[2], height_error_microns)
    print(f"Wrote {fig_path}")
    
    print("Rendering standalone 3D colormap figure (Ground Truth basis) ...")
    colormaps_dir = args.out_dir / "colormaps"
    colormaps_dir.mkdir(parents=True, exist_ok=True)
    heat_path = colormaps_dir / f"{test_name}_vs_{gt_name}_colormap.png"
    build_colormap_figure(ref, test_aligned, metrics, gt_name, test_name, heat_path, cam_elev, cam_azim, view_name, img_path, ref_extents[2], raw_extents[2], height_error_microns)
    print(f"Wrote {heat_path}")

    print("\nDone.")


if __name__ == "__main__":
    main()