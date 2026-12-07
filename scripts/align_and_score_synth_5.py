import argparse
from datetime import datetime
import os
import random
import cv2
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap, SymLogNorm
from mpl_toolkits.axes_grid1 import make_axes_locatable
import numpy as np
import pandas as pd
import scipy.ndimage as ndimage
from rembg import new_session, remove
import torch
import torch.nn.functional as F
import trimesh
import open3d as o3d
import copy

# ==========================================
# 1. Camera Math & Raycasting Module
# ==========================================

def get_normalized_intrinsics(K, W, H, max_dim, device):
    fx = K[0, 0] / (max_dim * 0.5)
    fy = K[1, 1] / (max_dim * 0.5)
    cx = (K[0, 2] - W * 0.5) / (max_dim * 0.5)
    cy = (K[1, 2] - H * 0.5) / (max_dim * 0.5)
    return torch.tensor([fx, fy, cx, cy], dtype=torch.float32, device=device)

def point_cloud_raycast_culling(p_cam, n_cam, p_2d, grid_res=1024, z_eps=0.15):
    ray_dirs = p_cam / (torch.norm(p_cam, dim=-1, keepdim=True) + 1e-8)
    facing_camera = (ray_dirs * n_cam).sum(dim=-1) < 0.15
    if not facing_camera.any():
        return facing_camera

    p_2d_facing = p_2d[facing_camera]
    z_facing = p_cam[facing_camera, 2]
    p_min, p_max = p_2d.min(dim=0)[0], p_2d.max(dim=0)[0]
    p_span = p_max - p_min + 1e-5

    u = torch.clamp(((p_2d_facing[:, 0] - p_min[0]) / p_span[0] * (grid_res - 1)).long(), 0, grid_res - 1)
    v = torch.clamp(((p_2d_facing[:, 1] - p_min[1]) / p_span[1] * (grid_res - 1)).long(), 0, grid_res - 1)
    flat_indices = v * grid_res + u

    sort_idx = torch.argsort(z_facing, descending=True)
    sorted_flat_indices = flat_indices[sort_idx]
    z_buffer = torch.full((grid_res * grid_res,), float("inf"), device=p_cam.device)
    z_buffer[sorted_flat_indices] = z_facing[sort_idx]

    depth_pass = z_facing <= (z_buffer[flat_indices] + z_eps)
    final_mask = facing_camera.clone()
    final_mask[facing_camera] = depth_pass
    return final_mask

def rasterize_sharp_mask(proj_2d, grid_res=256):
    u = ((proj_2d[:, 0] + 1.0) * 0.5 * (grid_res - 1)).long()
    v = ((proj_2d[:, 1] + 1.0) * 0.5 * (grid_res - 1)).long()
    valid = (u >= 0) & (u < grid_res) & (v >= 0) & (v < grid_res)
    u, v = u[valid], v[valid]

    canvas = torch.zeros((grid_res * grid_res,), dtype=torch.float32, device=proj_2d.device)
    canvas.index_fill_(0, v * grid_res + u, 1.0)
    canvas = canvas.view(1, 1, grid_res, grid_res)
    dilated = F.max_pool2d(canvas, kernel_size=3, stride=1, padding=1)
    return -F.max_pool2d(-dilated, kernel_size=3, stride=1, padding=1)[0, 0]

# ==========================================
# 2. Image Processing Module
# ==========================================

def prepare_image_targets(image_path, device, K, dist, quiet=False):
    if not quiet:
        print(f"Loading image: {image_path}")
    img_bgr = cv2.imread(image_path)
    h, w = img_bgr.shape[:2]
    new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, (w, h), 1, (w, h))
    img_bgr = cv2.undistort(img_bgr, K, dist, None, new_K)

    x, y, w_roi, h_roi = roi
    if w_roi > 0 and h_roi > 0:
        img_bgr = img_bgr[y : y + h_roi, x : x + w_roi]
        new_K[0, 2] -= x
        new_K[1, 2] -= y

    input_rgb = cv2.cvtColor(img_bgr, cv2.COLOR_BGR2RGB)
    session = new_session("u2net")
    _, target_mask = cv2.threshold(remove(input_rgb, session=session)[:, :, 3], 127, 255, cv2.THRESH_BINARY)
    H, W = target_mask.shape
    max_dim = float(max(H, W))

    y_idx, x_idx = np.where(target_mask > 0)
    target_2d = np.stack([(x_idx - W * 0.5) / (max_dim * 0.5), (y_idx - H * 0.5) / (max_dim * 0.5)], axis=-1)

    contours, _ = cv2.findContours(target_mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    largest_contour = max(contours, key=cv2.contourArea).reshape(-1, 2)
    contour_2d = np.stack([(largest_contour[:, 0] - W * 0.5) / (max_dim * 0.5), (largest_contour[:, 1] - H * 0.5) / (max_dim * 0.5)], axis=-1)

    dist_out = cv2.GaussianBlur(cv2.distanceTransform(255 - target_mask, cv2.DIST_L2, 5) / (max_dim * 0.5), (5, 5), 0)

    grid_y, grid_x = torch.meshgrid(
        torch.linspace(-1.0, 1.0, 256, device=device) * (max_dim / H),
        torch.linspace(-1.0, 1.0, 256, device=device) * (max_dim / W),
        indexing="ij",
    )
    mask_tensor = torch.tensor(target_mask > 127, dtype=torch.float32, device=device)[None, None, :, :]
    target_grid_sharp = (
        F.grid_sample(
            mask_tensor,
            torch.stack([grid_x, grid_y], dim=-1)[None, :, :, :],
            mode="bilinear", align_corners=False, padding_mode="zeros",
        )[0, 0] > 0.5
    ).float()

    return {
        "rgb": input_rgb, "W": W, "H": H, "max_dim": max_dim, "new_K": new_K,
        "target_2d_gpu": torch.tensor(target_2d, dtype=torch.float32, device=device),
        "contour_2d_gpu": torch.tensor(contour_2d, dtype=torch.float32, device=device),
        "dist_out_gpu": torch.tensor(dist_out, dtype=torch.float32, device=device),
        "target_grid_sharp": target_grid_sharp,
    }

# ==========================================
# 3. Mesh Z-Grounding Only (Decoupled Stage 1)
# ==========================================

def load_and_z_ground_meshes(gt_path, recon_path, device, pts_per_sq_mm=4.0, quiet=False):
    if not quiet:
        print("Loading meshes and Z-grounding...")
    gt_mesh = trimesh.load(gt_path)
    recon_mesh = trimesh.load(recon_path)

    up_axis = int(np.argmax(gt_mesh.extents))

    # Standardize up-axis to Z
    if up_axis == 1:
        T_swap = np.array([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
        gt_mesh.apply_transform(T_swap)
        recon_mesh.apply_transform(T_swap)
    elif up_axis == 0:
        T_swap = np.array([[0, 0, 1, 0], [0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1]])
        gt_mesh.apply_transform(T_swap)
        recon_mesh.apply_transform(T_swap)

    # Floor to Z=0
    T_floor_gt = trimesh.transformations.translation_matrix([0, 0, -gt_mesh.vertices[:, 2].min()])
    T_floor_recon = trimesh.transformations.translation_matrix([0, 0, -recon_mesh.vertices[:, 2].min()])
    gt_mesh.apply_transform(T_floor_gt)
    recon_mesh.apply_transform(T_floor_recon)

    # Center XY on base geometric footprint (Not 3D centroid)
    def center_footprint(mesh):
        z_min = mesh.vertices[:, 2].min()
        z_threshold = 0.05 * (mesh.bounds[1, 2] - z_min)
        base_mask = mesh.vertices[:, 2] <= (z_min + z_threshold)
        if np.any(base_mask):
            base_center = np.mean(mesh.vertices[base_mask, :2], axis=0)
            mesh.vertices[:, 0] -= base_center[0]
            mesh.vertices[:, 1] -= base_center[1]

    center_footprint(gt_mesh)
    center_footprint(recon_mesh)

    gt_sample_count = max(20000, min(int(gt_mesh.area * pts_per_sq_mm), 50000))
    recon_sample_count = max(20000, min(int(recon_mesh.area * pts_per_sq_mm), 50000))

    np.random.seed(42)
    random.seed(42)
    gt_pts_raw, gt_face_idx = trimesh.sample.sample_surface(gt_mesh, gt_sample_count, seed=42)
    gt_normals_raw = gt_mesh.face_normals[gt_face_idx]
    recon_pts_raw, recon_face_idx = trimesh.sample.sample_surface(recon_mesh, recon_sample_count, seed=42)
    recon_normals_raw = recon_mesh.face_normals[recon_face_idx]

    return {
        "gt_pts_gpu": torch.tensor(gt_pts_raw, dtype=torch.float32, device=device),
        "gt_normals_gpu": F.normalize(torch.tensor(gt_normals_raw, device=device, dtype=torch.float32), dim=-1),
        "recon_pts_gpu": torch.tensor(recon_pts_raw, dtype=torch.float32, device=device),
        "recon_normals_gpu": F.normalize(torch.tensor(recon_normals_raw, device=device, dtype=torch.float32), dim=-1),
        "z_max": gt_mesh.vertices[:, 2].max(),
        "gt_mesh": gt_mesh,
        "recon_mesh": recon_mesh,
    }

# ==========================================
# 4. Independent Silhouette Optimizer (Decoupled Stage 2)
# ==========================================

def optimize_mesh_silhouette(active_pts, active_normals, img_dict, intrinsics_tensor, R_calib, C_w_current, device, optimize_scale=False, steps=150):
    target_2d_gpu, target_grid_sharp, contour_2d_gpu, dist_out_gpu = (
        img_dict["target_2d_gpu"], img_dict["target_grid_sharp"],
        img_dict["contour_2d_gpu"], img_dict["dist_out_gpu"],
    )
    W, H, max_dim = img_dict["W"], img_dict["H"], img_dict["max_dim"]
    mask_min, mask_max = target_2d_gpu.min(dim=0)[0], target_2d_gpu.max(dim=0)[0]
    mask_center = (mask_min + mask_max) * 0.5

    best_iou, best_az_rad = -1.0, 0.0

    # 1. Macro Azimuth Sweep
    with torch.no_grad():
        for test_az_deg in np.linspace(0.0, 359.0, 360):
            cos_d, sin_d = np.cos(np.radians(test_az_deg)), np.sin(np.radians(test_az_deg))
            R_z_obj = torch.tensor([[cos_d, -sin_d, 0.0], [sin_d, cos_d, 0.0], [0.0, 0.0, 1.0]], device=device, dtype=torch.float32)

            p_cam = ((active_pts @ R_z_obj.T) - C_w_current) @ R_calib.T
            n_cam = (active_normals @ R_z_obj.T) @ R_calib.T
            if not (p_cam[:, 2] > 1.0).any(): continue

            z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
            p_2d = torch.cat([
                intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth) + intrinsics_tensor[2],
                intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth) + intrinsics_tensor[3],
            ], dim=-1)

            valid_mask = (p_cam[:, 2] > 1.0) & point_cloud_raycast_culling(p_cam, n_cam, p_2d, grid_res=1024, z_eps=0.15)
            p_2d_vis = p_2d[valid_mask]
            if len(p_2d_vis) < 100: continue

            p_min, p_max = p_2d_vis.min(dim=0)[0], p_2d_vis.max(dim=0)[0]
            tr = torch.tensor([mask_center[0] - ((p_min[0] + p_max[0]) * 0.5), mask_max[1] - p_max[1]], device=device, dtype=torch.float32)

            valid_p_2d = (p_2d_vis + tr)[(p_2d_vis + tr)[:, 1] >= (mask_min[1] - 0.01)]
            if len(valid_p_2d) < 100: continue

            pred_mask = rasterize_sharp_mask(valid_p_2d)
            inter = (pred_mask * target_grid_sharp).sum()
            union = (pred_mask + target_grid_sharp - pred_mask * target_grid_sharp).sum() + 1e-6
            iou = (inter / union).item()

            if iou > best_iou: best_iou, best_az_rad = iou, np.radians(test_az_deg)

    # 2. Refinement Initialization
    delta_azim = torch.tensor(best_az_rad, device=device, dtype=torch.float32, requires_grad=True)
    delta_pitch = torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True)
    delta_roll = torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True)
    
    with torch.no_grad():
        cos_d, sin_d = np.cos(best_az_rad), np.sin(best_az_rad)
        R_z_obj = torch.tensor([[cos_d, -sin_d, 0.0], [sin_d, cos_d, 0.0], [0.0, 0.0, 1.0]], device=device, dtype=torch.float32)
        p_cam0 = ((active_pts @ R_z_obj.T) - C_w_current) @ R_calib.T
        z_depth = torch.clamp(p_cam0[:, 2:3], min=1.0)
        p0 = torch.cat([
            intrinsics_tensor[0] * (p_cam0[:, 0:1] / z_depth) + intrinsics_tensor[2],
            intrinsics_tensor[1] * (p_cam0[:, 1:2] / z_depth) + intrinsics_tensor[3],
        ], dim=-1)
        p0_min, p0_max = p0.min(dim=0)[0], p0.max(dim=0)[0]
        init_trans = torch.tensor([mask_center[0] - ((p0_min[0] + p0_max[0]) * 0.5), mask_max[1] - p0_max[1]], device=device, dtype=torch.float32)

    trans_2d = init_trans.clone().detach().requires_grad_(True)
    
    opt_params = [{"params": [delta_azim], "lr": 0.01}, {"params": [delta_pitch, delta_roll], "lr": 0.001}, {"params": [trans_2d], "lr": 0.01}]
    scale_param = torch.tensor(1.0, device=device, dtype=torch.float32)
    
    if optimize_scale:
        scale_param = torch.tensor(1.0, device=device, dtype=torch.float32, requires_grad=True)
        opt_params.append({"params": [scale_param], "lr": 0.005})

    optimizer = torch.optim.Adam(opt_params)
    scheduler = torch.optim.lr_scheduler.CosineAnnealingLR(optimizer, T_max=steps, eta_min=1e-5)
    
    pts_opt_sub, n_opt_sub, target_opt_sub = active_pts[::15], active_normals[::15], target_2d_gpu[::20]

    for step in range(steps):
        optimizer.zero_grad()
        cos_d, sin_d, zero, one = torch.cos(delta_azim), torch.sin(delta_azim), torch.tensor(0.0, device=device), torch.tensor(1.0, device=device)
        R_z_obj = torch.stack([torch.stack([cos_d, -sin_d, zero]), torch.stack([sin_d, cos_d, zero]), torch.stack([zero, zero, one])])
        cp, sp, cr, sr = torch.cos(delta_pitch), torch.sin(delta_pitch), torch.cos(delta_roll), torch.sin(delta_roll)
        R_pitch = torch.stack([torch.stack([one, zero, zero]), torch.stack([zero, cp, -sp]), torch.stack([zero, sp, cp])])
        R_roll = torch.stack([torch.stack([cr, -sr, zero]), torch.stack([sr, cr, zero]), torch.stack([zero, zero, one])])

        scaled_pts = pts_opt_sub * scale_param if optimize_scale else pts_opt_sub
        p_cam = ((scaled_pts @ (R_roll @ R_pitch @ R_z_obj).T) - C_w_current) @ R_calib.T
        n_cam = (n_opt_sub @ (R_roll @ R_pitch @ R_z_obj).T) @ R_calib.T
        
        z_depth = torch.clamp(p_cam[:, 2:3], min=0.5)
        proj_2d = torch.cat([
            intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth) + intrinsics_tensor[2],
            intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth) + intrinsics_tensor[3],
        ], dim=-1) + trans_2d
        
        proj_2d_vis = proj_2d[point_cloud_raycast_culling(p_cam, n_cam, proj_2d, grid_res=1024, z_eps=0.15)]
        if len(proj_2d_vis) < 50: proj_2d_vis = proj_2d

        d_contour = torch.cdist(proj_2d_vis, contour_2d_gpu, p=2)
        gx_norm, gy_norm = proj_2d_vis[:, 0] * (max_dim / W), proj_2d_vis[:, 1] * (max_dim / H)
        x_pix, y_pix = (gx_norm + 1.0) * 0.5 * (W - 1), (gy_norm + 1.0) * 0.5 * (H - 1)
        x0, y0 = torch.clamp(torch.floor(x_pix).long(), 0, W - 1), torch.clamp(torch.floor(y_pix).long(), 0, H - 1)
        x1, y1 = torch.clamp(x0 + 1, 0, W - 1), torch.clamp(y0 + 1, 0, H - 1)

        wa, wb, wc, wd = ((x1.float() - x_pix) * (y1.float() - y_pix), (x1.float() - x_pix) * (y_pix - y0.float()), (x_pix - x0.float()) * (y1.float() - y_pix), (x_pix - x0.float()) * (y_pix - y0.float()))
        outside_loss = (wa * dist_out_gpu[y0, x0] + wb * dist_out_gpu[y1, x0] + wc * dist_out_gpu[y0, x1] + wd * dist_out_gpu[y1, x1]).mean()
        d_interior = torch.cdist(proj_2d_vis, target_opt_sub, p=2)

        loss = 2.0 * d_contour.min(dim=0)[0].mean() + 1.5 * outside_loss + 0.2 * (d_interior.min(dim=0)[0].mean() + 0.5 * d_interior.min(dim=1)[0].mean()) + 2.0 * (delta_pitch**2 + delta_roll**2)
        loss.backward()
        optimizer.step()
        scheduler.step()

    final_R = (R_roll @ R_pitch @ R_z_obj).T
    final_scale = scale_param.detach() if optimize_scale else 1.0

    # Render final mask to compute 2D IoU
    with torch.no_grad():
        scaled_pts = active_pts * final_scale
        p_cam = ((scaled_pts @ final_R) - C_w_current) @ R_calib.T
        z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
        proj_2d = torch.cat([
            intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth) + intrinsics_tensor[2],
            intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth) + intrinsics_tensor[3],
        ], dim=-1) + trans_2d.detach()
        pred_mask = rasterize_sharp_mask(proj_2d)
        inter = (pred_mask * target_grid_sharp).sum()
        union = (pred_mask + target_grid_sharp - pred_mask * target_grid_sharp).sum() + 1e-6
        iou = (inter / union).item()

    return final_scale, final_R.detach(), trans_2d.detach(), iou

# ==========================================
# 5. Shell ICP & Validation (Decoupled Stage 3 & 4)
# ==========================================

def run_visible_shell_icp(gt_vis_pts, recon_vis_pts):
    """Internal Partial-to-Partial Open3D ICP strictly on camera-facing shells"""
    source = o3d.geometry.PointCloud()
    source.points = o3d.utility.Vector3dVector(recon_vis_pts.cpu().numpy().astype(np.float64))
    source.estimate_normals(search_param=o3d.geometry.KDTreeSearchParamHybrid(radius=2.0, max_nn=30))

    target = o3d.geometry.PointCloud()
    target.points = o3d.utility.Vector3dVector(gt_vis_pts.cpu().numpy().astype(np.float64))
    target.estimate_normals(search_param=o3d.geometry.KDTreeSearchParamHybrid(radius=2.0, max_nn=30))

    icp_result = o3d.pipelines.registration.registration_icp(
        source, target, max_correspondence_distance=2.0,
        init=np.eye(4),
        estimation_method=o3d.pipelines.registration.TransformationEstimationPointToPlane(),
        criteria=o3d.pipelines.registration.ICPConvergenceCriteria(max_iteration=50)
    )
    return torch.tensor(icp_result.transformation, dtype=torch.float32)

def compute_exact_visible_surface_error(gt_vis_pts, gt_vis_normals, recon_mesh_trimesh):
    verts = o3d.core.Tensor(np.ascontiguousarray(recon_mesh_trimesh.vertices, dtype=np.float32))
    faces = o3d.core.Tensor(np.ascontiguousarray(recon_mesh_trimesh.faces, dtype=np.int64))
    recon_t = o3d.t.geometry.TriangleMesh(verts, faces)

    scene = o3d.t.geometry.RaycastingScene()
    scene.add_triangles(recon_t)

    gt_pts_np = gt_vis_pts.cpu().numpy().astype(np.float64)
    gt_normals_np = gt_vis_normals.cpu().numpy().astype(np.float64)
    query = o3d.core.Tensor(np.ascontiguousarray(gt_pts_np, dtype=np.float32))

    result = scene.compute_closest_points(query)
    nearest_surface_pts = result["points"].numpy().astype(np.float64)

    delta_xyz = nearest_surface_pts - gt_pts_np
    signs = np.sign(np.sum(delta_xyz * gt_normals_np, axis=1))
    signs[signs == 0.0] = 1.0

    signed_p2p_microns = np.linalg.norm(delta_xyz, axis=1) * signs * 1000.0
    dist_recon_mm = np.linalg.norm(delta_xyz, axis=1)

    return (
        torch.tensor(signed_p2p_microns, dtype=torch.float32, device=gt_vis_pts.device),
        dist_recon_mm,
        torch.tensor(nearest_surface_pts[:, 2], dtype=torch.float32, device=gt_vis_pts.device)
    )

def execute_decoupled_scoring_pipeline(gt_dict, img_dict, device, K, extrinsics_path, print_z, quiet=False):
    calib = np.load(extrinsics_path)
    R_calib = torch.tensor(calib["R"], device=device, dtype=torch.float32)
    C_w_calib = -R_calib.T @ torch.tensor(calib["tvec"].flatten(), device=device, dtype=torch.float32)

    actual_print_z = float(print_z) if print_z is not None else gt_dict["z_max"]
    C_w_current = C_w_calib.clone()
    C_w_current[2] += actual_print_z
    
    W, H, max_dim = img_dict["W"], img_dict["H"], img_dict["max_dim"]
    intrinsics = get_normalized_intrinsics(K, W, H, max_dim, device)

    # --- STAGE 2: Independent Silhouette Optimization ---
    if not quiet: print("\n[Stage 2] Aligning Ground Truth macro pose to image...")
    partition_mask_gt = gt_dict["gt_pts_gpu"][:, 2] <= actual_print_z
    gt_active_pts = gt_dict["gt_pts_gpu"][partition_mask_gt]
    gt_active_normals = gt_dict["gt_normals_gpu"][partition_mask_gt]
    _, R_gt, T2d_gt, _ = optimize_mesh_silhouette(gt_active_pts, gt_active_normals, img_dict, intrinsics, R_calib, C_w_current, device, optimize_scale=False)

    if not quiet: print("[Stage 2] Testing Locked vs Optimized Scale on Reconstruction...")
    recon_active_pts = gt_dict["recon_pts_gpu"]
    recon_active_normals = gt_dict["recon_normals_gpu"]
    
    # Run A: Locked Mechanical Z-Scale
    scale_A, R_A, T2d_A, iou_A = optimize_mesh_silhouette(recon_active_pts, recon_active_normals, img_dict, intrinsics, R_calib, C_w_current, device, optimize_scale=False)
    # Run B: 2D Image Optimized Scale
    scale_B, R_B, T2d_B, iou_B = optimize_mesh_silhouette(recon_active_pts, recon_active_normals, img_dict, intrinsics, R_calib, C_w_current, device, optimize_scale=True)

    # Mechanical Scale Preference: Only accept optimized scale if it yields >2% IoU improvement
    if iou_B > (iou_A + 0.02):
        scale_recon, R_recon, T2d_recon = scale_B, R_B, T2d_B
        if not quiet: print(f"    -> Selected Optimized Scale ({float(scale_recon):.4f}) | IoU: {iou_B:.4f} vs {iou_A:.4f}")
        iou_selected = iou_B
    else:
        scale_recon, R_recon, T2d_recon = scale_A, R_A, T2d_A
        if not quiet: print(f"    -> Selected Locked Z-Scale (1.000) | IoU: {iou_A:.4f} (Optimized was {iou_B:.4f})")
        iou_selected = iou_A

    # --- STAGE 3: Visible Shell Culling ---
    if not quiet: print("[Stage 3] Extracting camera-facing shells...")
    gt_pts_macro = gt_active_pts @ R_gt
    gt_normals_macro = gt_active_normals @ R_gt
    gt_cam = (gt_pts_macro - C_w_current) @ R_calib.T
    gt_n_cam = gt_normals_macro @ R_calib.T
    
    z_depth_gt = torch.clamp(gt_cam[:, 2:3], min=1e-3)
    px_gt = intrinsics[0] * (gt_cam[:, 0:1] / z_depth_gt) + intrinsics[2] + T2d_gt[0]
    py_gt = intrinsics[1] * (gt_cam[:, 1:2] / z_depth_gt) + intrinsics[3] + T2d_gt[1]
    
    vis_mask_gt = point_cloud_raycast_culling(gt_cam, gt_n_cam, torch.cat([px_gt, py_gt], dim=-1), grid_res=1024, z_eps=0.15)
    view_dirs_gt = -gt_cam / (torch.norm(gt_cam, dim=-1, keepdim=True) + 1e-8)
    grazing_mask_gt = (view_dirs_gt * gt_n_cam).sum(dim=-1) >= 0.05 
    gt_vis_pts = gt_pts_macro[vis_mask_gt & grazing_mask_gt]
    gt_vis_normals = gt_normals_macro[vis_mask_gt & grazing_mask_gt]

    recon_pts_macro = (recon_active_pts * scale_recon) @ R_recon
    recon_normals_macro = recon_active_normals @ R_recon
    recon_cam = (recon_pts_macro - C_w_current) @ R_calib.T
    recon_n_cam = recon_normals_macro @ R_calib.T
    
    z_depth_rec = torch.clamp(recon_cam[:, 2:3], min=1e-3)
    px_rec = intrinsics[0] * (recon_cam[:, 0:1] / z_depth_rec) + intrinsics[2] + T2d_recon[0]
    py_rec = intrinsics[1] * (recon_cam[:, 1:2] / z_depth_rec) + intrinsics[3] + T2d_recon[1]
    
    vis_mask_rec = point_cloud_raycast_culling(recon_cam, recon_n_cam, torch.cat([px_rec, py_rec], dim=-1), grid_res=1024, z_eps=0.15)
    recon_vis_pts = recon_pts_macro[vis_mask_rec]

    # --- STAGE 4: Internal Partial-to-Partial ICP ---
    if not quiet: print("[Stage 4] Bypassing internal Open3D ICP to preserve silhouette scale...")
    # ICP is completely disabled here to prevent the AI puffiness from dragging the model forward into a red envelope
    T_icp = torch.eye(4, dtype=torch.float32, device=device)

    # Apply all transformations to the full Trimesh object
    recon_mesh = gt_dict["recon_mesh"]
    recon_mesh.apply_scale(float(scale_recon))  # Explicit float cast prevents .item() crash
    
    # Construct 4x4 matrix for macro rotation
    T_macro = np.eye(4)
    T_macro[:3, :3] = R_recon.cpu().numpy()
    recon_mesh.apply_transform(T_macro)
    
    # Apply final ICP Micro-snap (which is currently Identity)
    recon_mesh.apply_transform(T_icp.cpu().numpy())

    # Transform tensor points for final scoring
    ones = torch.ones((recon_pts_macro.shape[0], 1), device=device)
    recon_pts_final_4d = torch.cat([recon_pts_macro, ones], dim=1) @ T_icp.T
    recon_pts_final = recon_pts_final_4d[:, :3]
    
    recon_cam_final = (recon_pts_final - C_w_current) @ R_calib.T
    recon_n_cam_final = recon_normals_macro @ T_icp[:3, :3].T @ R_calib.T
    z_depth_rec_final = torch.clamp(recon_cam_final[:, 2:3], min=1e-3)
    px_rec_final = intrinsics[0] * (recon_cam_final[:, 0:1] / z_depth_rec_final) + intrinsics[2] + T2d_recon[0]
    py_rec_final = intrinsics[1] * (recon_cam_final[:, 1:2] / z_depth_rec_final) + intrinsics[3] + T2d_recon[1]
    
    vis_mask_rec_final = point_cloud_raycast_culling(recon_cam_final, recon_n_cam_final, torch.cat([px_rec_final, py_rec_final], dim=-1), grid_res=1024, z_eps=0.15)
    
    if len(gt_vis_pts) == 0:
        return None

    # --- STAGE 5: Exact Scoring ---
    if not quiet: print("[Stage 5] Computing Defect Metrics...")
    signed_p2p_microns, dist_recon_mm, nearest_rec_z = compute_exact_visible_surface_error(
        gt_vis_pts, gt_vis_normals, recon_mesh
    )

    mae_100 = torch.abs(signed_p2p_microns).mean().item() if len(signed_p2p_microns) > 0 else 0.0
    surface_dft_100 = signed_p2p_microns.mean().item() if len(signed_p2p_microns) > 0 else 0.0
      
    failure_threshold_mm = 1.5 
    defect_volume_mask = dist_recon_mm > failure_threshold_mm
    defect_volume_pct = (np.sum(defect_volume_mask) / len(dist_recon_mm)) * 100.0 if len(dist_recon_mm) > 0 else 0.0

    dynamic_threshold_mm = float(np.percentile(dist_recon_mm, 95))
    valid_gt_mask = dist_recon_mm < dynamic_threshold_mm
    valid_signed_microns = signed_p2p_microns[valid_gt_mask]

    if len(valid_signed_microns) > 0:
      abs_errors = torch.abs(valid_signed_microns)
      mae, surface_dft = abs_errors.mean().item(), valid_signed_microns.mean().item()
      bbox_diag_mm = torch.norm(gt_vis_pts.max(dim=0)[0] - gt_vis_pts.min(dim=0)[0]).item()
      mse_mm = ((abs_errors / 1000.0) ** 2).mean().item()
      psnr = 10 * np.log10((bbox_diag_mm**2) / mse_mm) if mse_mm > 0 else 100.0

      z_gt, z_rec = gt_vis_pts[valid_gt_mask, 2], nearest_rec_z[valid_gt_mask]
      mu_x, mu_y, var_x, var_y = z_gt.mean().item(), z_rec.mean().item(), z_gt.var().item(), z_rec.var().item()
      cov_xy = torch.mean((z_gt - mu_x) * (z_rec - mu_y)).item()
      c1, c2 = (0.01 * bbox_diag_mm) ** 2, (0.03 * bbox_diag_mm) ** 2
      ssim = ((2 * mu_x * mu_y + c1) * (2 * cov_xy + c2)) / ((mu_x**2 + mu_y**2 + c1) * (var_x + var_y + c2))
    else:
      mae, surface_dft, psnr, ssim = 0, 0, 0, 0

    px_gt_denorm = (px_gt[vis_mask_gt & grazing_mask_gt] * (max_dim * 0.5) + (W * 0.5)).cpu().numpy()
    py_gt_denorm = (py_gt[vis_mask_gt & grazing_mask_gt] * (max_dim * 0.5) + (H * 0.5)).cpu().numpy()
    
    px_recon_denorm = (px_rec_final[vis_mask_rec_final] * (max_dim * 0.5) + (W * 0.5)).cpu().numpy()
    py_recon_denorm = (py_rec_final[vis_mask_rec_final] * (max_dim * 0.5) + (H * 0.5)).cpu().numpy()
    
    px_steep = (px_gt[vis_mask_gt & (~grazing_mask_gt)] * (max_dim * 0.5) + (W * 0.5)).cpu().numpy()
    py_steep = (py_gt[vis_mask_gt & (~grazing_mask_gt)] * (max_dim * 0.5) + (H * 0.5)).cpu().numpy()

    return {
        "px_gt": px_gt_denorm, "py_gt": py_gt_denorm,
        "px_recon": px_recon_denorm, "py_recon": py_recon_denorm,
        "px_steep": px_steep, "py_steep": py_steep,
        "errors_microns": signed_p2p_microns.cpu().numpy(),
        "metrics": {
            "mae": mae, "surface_dft": surface_dft, "psnr": psnr, "ssim": ssim,
            "iou_image": iou_selected, "iou_mesh": 0.0,
            "defect_volume_pct": defect_volume_pct,
            "mae_100": mae_100, "surface_dft_100": surface_dft_100
        },
    }

# ==========================================
# 6. Visualization & Main Orchestrator
# ==========================================

def project_and_visualize_combined(validation_results, img_dict, output_path=None, quiet=False):
  if validation_results is None: return
  if not quiet: print("Projecting Raycasted models and rendering Visualizers...")
  W, H, bg_img = img_dict["W"], img_dict["H"], img_dict["rgb"]

  px_gt, py_gt, px_recon, py_recon = (
      validation_results["px_gt"], validation_results["py_gt"],
      validation_results["px_recon"], validation_results["py_recon"],
  )
  px_steep, py_steep = validation_results["px_steep"], validation_results["py_steep"]
  
  defect_pct = validation_results["metrics"]["defect_volume_pct"]
  mae = validation_results["metrics"]["mae"]
  all_errors = validation_results["errors_microns"]
  custom_error_cmap = LinearSegmentedColormap.from_list("blue_green_red", ["#08519c", "#41b6c4", "#74C476", "#fdae6b", "#de2d26"], N=256)

  fig1, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(18, 7))
  ax1.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax1.set_xlim(0, W); ax1.set_ylim(H, 0); ax1.set_title("Raw Undistorted 2D Image", fontsize=14, pad=15)
  ax2.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax2.scatter(px_gt, py_gt, s=0.075, c="dodgerblue", alpha=0.8, label="Ground Truth Partition")
  ax2.set_xlim(0, W); ax2.set_ylim(H, 0); ax2.set_title("Raycasted GT Projection", fontsize=14, pad=30)
  ax2.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, -0.08), fontsize="large", framealpha=0.9)
  ax3.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax3.scatter(px_gt, py_gt, s=0.075, c="dodgerblue", alpha=0.4, label="Ground Truth")
  ax3.scatter(px_recon, py_recon, s=0.075, c="red", alpha=0.6, label="Reconstruction")
  ax3.set_xlim(0, W); ax3.set_ylim(H, 0); ax3.set_title("Solid GT + Recon Overlay", fontsize=14, pad=35)
  ax3.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, -0.08), fontsize="large", framealpha=0.9)

  for ax in [ax1, ax2, ax3]:
    ax.set_aspect("equal"); ax.set_frame_on(False)
    ax.get_xaxis().set_visible(False); ax.get_yaxis().set_visible(False)
    for spine in ax.spines.values(): spine.set_visible(False)
  fig1.subplots_adjust(left=0.02, right=0.98, top=0.85, bottom=0.02, wspace=0.1)

  if output_path:
    base, ext = os.path.splitext(output_path)
    fig1_path = f"{base}_views{ext}"
    fig1.savefig(fig1_path, dpi=200, bbox_inches="tight")
  plt.close(fig1)

  fig2, ax4 = plt.subplots(figsize=(8, 7))
  pad = 50
  x_min, x_max = px_gt.min() - pad, px_gt.max() + pad
  y_min, y_max = py_gt.min() - pad, py_gt.max() + pad
  
  ax4.scatter(px_gt, py_gt, c="#e2e8f0", s=1.0, alpha=0.3)
      
  if len(px_steep) > 0:
      ax4.scatter(px_steep, py_steep, c="magenta", s=1.0, alpha=0.6)

  vmax_val = max(np.abs(all_errors).max(), 500.0) 
  norm = SymLogNorm(linthresh=250.0, vmin=-vmax_val, vmax=vmax_val, base=10)
  sc = ax4.scatter(px_gt, py_gt, c=all_errors, s=2.0, cmap=custom_error_cmap, norm=norm, alpha=1.0, edgecolors="none", rasterized=True)
  
  divider = make_axes_locatable(ax4)
  cax = divider.append_axes("right", size="5%", pad=0.1)
  
  manual_ticks = [-100000, -10000, -1000, -250, 0, 250, 1000, 10000, 100000]
  cbar = fig2.colorbar(sc, cax=cax, ticks=manual_ticks)
  cbar.set_label("Distance From Target (Microns, SymLog Scale)", rotation=270, labelpad=15, fontsize=12)
  cbar.ax.set_yticklabels([str(t) for t in manual_ticks]) 
  
  if len(px_steep) > 0: 
      ax4.legend(
          handles=[plt.Line2D([0], [0], marker='o', color='w', markerfacecolor='magenta', markersize=8, alpha=0.6, label="Excluded (Grazing Angle)")],
          loc="upper center", bbox_to_anchor=(0.5, -0.08), ncol=1, fontsize=10, framealpha=0.9
      ) 

  title_color = "red" if defect_pct > 0.5 else "black"
  ax4.set_title(
      f"Surface Deviation over Ground Truth\nInlier MAE (95%): {mae:.1f} \u03bcm | Defect Vol (>1.5mm): {defect_pct:.2f}%", 
      fontsize=14, pad=15, color=title_color, fontweight="bold"
  )

  ax4.set_xlim(x_min, x_max); ax4.set_ylim(y_max, y_min) 
  ax4.set_aspect("equal"); ax4.set_frame_on(False)
  ax4.get_xaxis().set_visible(False); ax4.get_yaxis().set_visible(False)
  for spine in ax4.spines.values(): spine.set_visible(False)
  fig2.subplots_adjust(bottom=0.15)

  if output_path:
    base, ext = os.path.splitext(output_path)
    fig2_path = f"{base}_score{ext}"
    fig2.savefig(fig2_path, dpi=200, bbox_inches="tight")
    if not quiet: 
        print(f"Saved 3D viewers to {fig1_path}")
        print(f"Saved scoring plot to {fig2_path}")
  plt.close(fig2)

def generate_adaptive_histogram(errors_microns, base_output_path, quiet=False):
    if len(errors_microns) == 0: return

    output_dir = os.path.dirname(base_output_path)
    hist_dir = os.path.join(output_dir, "histograms")
    os.makedirs(hist_dir, exist_ok=True)
    
    lin_thresh = 250.0
    max_abs = float(max(np.abs(errors_microns).max(), lin_thresh * 2))
    
    neg_bins = -np.geomspace(max_abs, lin_thresh, 50)
    pos_bins = np.geomspace(lin_thresh, max_abs, 50)
    lin_bins = np.linspace(-lin_thresh, lin_thresh, 100)
    adaptive_bins = np.concatenate([neg_bins, lin_bins[1:-1], pos_bins])

    fig, ax = plt.subplots(figsize=(10, 6))
    ax.hist(errors_microns, bins=adaptive_bins, color="#41b6c4", edgecolor="black", linewidth=0.3)
    ax.set_xscale("symlog", linthresh=lin_thresh)
    ax.set_yscale("log")
    
    ax.set_title("Surface Deviation Frequency (Adaptive SymLog Bins)", fontsize=14, fontweight="bold", pad=15)
    ax.set_xlabel("Distance From Target (\u03bcm)", fontsize=12)
    ax.set_ylabel("Vertex Count (Log Scale)", fontsize=12)
    
    manual_ticks = [-100000, -10000, -1000, -250, 0, 250, 1000, 10000, 100000]
    ax.set_xticks(manual_ticks)
    ax.set_xticklabels([str(t) for t in manual_ticks], rotation=45)
    ax.grid(True, which="major", axis="both", linestyle="--", alpha=0.3)

    base_name = os.path.basename(base_output_path)
    hist_filename = base_name.replace("_score", "_hist").replace(".jpg", ".png")
    hist_path = os.path.join(hist_dir, hist_filename)
    
    fig.subplots_adjust(bottom=0.15)
    fig.savefig(hist_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    if not quiet: print(f"Saved adaptive histogram to {hist_path}")

def main():
  os.environ["CUBLAS_WORKSPACE_CONFIG"] = ":4096:8"
  torch.use_deterministic_algorithms(True, warn_only=False)
  os.environ["PYTHONHASHSEED"] = "42"
  random.seed(42); np.random.seed(42); torch.manual_seed(42)
  if torch.cuda.is_available():
    torch.cuda.manual_seed_all(42)
    torch.backends.cudnn.deterministic = True
    torch.backends.cudnn.benchmark = False

  parser = argparse.ArgumentParser(description="Decoupled Macro-Silhouette Alignment with Mechanical Scale Preference")
  parser.add_argument("--img", type=str, required=True, help="Target 2D image")
  parser.add_argument("--gt", type=str, required=True, help="Aligned GT mesh (Full STL)")
  parser.add_argument("--recon", type=str, required=True, help="Aligned Recon mesh (Partial STL)")
  parser.add_argument("--k_matrix", type=str, required=True, help="Path to camera_matrix.npy")
  parser.add_argument("--dist_coeff", type=str, required=True, help="Path to dist_coeffs.npy")
  parser.add_argument("--extrinsics", type=str, required=True, help="Path to checkerboard extrinsics.npz")
  parser.add_argument("--print_z", type=float, default=None, help="Exact calculated Z-travel based on layer height")
  parser.add_argument("--threshold", type=float, default=3.0, help="Distance threshold in mm for outlier culling")
  parser.add_argument("--output", type=str, default=None, help="Save path for visualization plot")
  parser.add_argument("--csv_out", type=str, default=None, help="Save path for the summary metrics CSV")
  parser.add_argument("--quiet", "-q", action="store_true", help="Suppress non-essential terminal logging outputs")
  args = parser.parse_args()

  device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

  def load_calib_array(path): return np.load(path) if path.endswith(".npy") else np.loadtxt(path)

  K, dist = load_calib_array(args.k_matrix).astype(np.float32), load_calib_array(args.dist_coeff).astype(np.float32)

  img_dict = prepare_image_targets(args.img, device, K, dist, quiet=args.quiet)
  gt_dict = load_and_z_ground_meshes(args.gt, args.recon, device, quiet=args.quiet)

  validation_results = execute_decoupled_scoring_pipeline(gt_dict, img_dict, device, img_dict["new_K"], args.extrinsics, args.print_z, quiet=args.quiet)

  if validation_results and args.output:
    project_and_visualize_combined(validation_results, img_dict, output_path=args.output, quiet=args.quiet)
    generate_adaptive_histogram(validation_results["errors_microns"], args.output, quiet=args.quiet)
    
    csv_path = args.csv_out if args.csv_out else (args.output.replace(".png", "_metrics.csv").replace(".jpg", "_metrics.csv"))
    metrics = validation_results["metrics"]

    row_data = {
        "Timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "Ground_Truth_File": os.path.basename(args.gt),
        "Reconstruction_File": os.path.basename(args.recon),
        "Inlier_MAE_95_Microns": metrics["mae"],
        "Inlier_DFT_95_Microns": metrics["surface_dft"],
        "Global_MAE_Microns": metrics["mae_100"],
        "Global_DFT_Microns": metrics["surface_dft_100"],
        "Defect_Volume_Pct_1_5mm": metrics["defect_volume_pct"],
        "SSIM": metrics["ssim"],
        "PSNR": metrics["psnr"],
        "IoU_Image": metrics["iou_image"]
    }
    
    df_new = pd.DataFrame([row_data])
    file_exists = os.path.exists(csv_path)
    df_new.to_csv(csv_path, mode="a", header=not file_exists, index=False, float_format="%.4f")
    if not args.quiet: print(f"Appended run metrics to log file: {csv_path}")

if __name__ == "__main__":
  main()