import os
import csv
import json
import random
import argparse
import numpy as np
import torch
import torch.nn.functional as F
import trimesh
import cv2
import matplotlib.pyplot as plt
from rembg import remove, new_session

# ==========================================
# 1. Camera Math & Raycasting Module
# ==========================================

def get_normalized_intrinsics(K, W, H, max_dim, device):
    fx = K[0, 0] / (max_dim * 0.5)
    fy = K[1, 1] / (max_dim * 0.5)
    cx = (K[0, 2] - W * 0.5) / (max_dim * 0.5)
    cy = (K[1, 2] - H * 0.5) / (max_dim * 0.5)
    return torch.tensor([fx, fy, cx, cy], dtype=torch.float32, device=device)

def exact_trimesh_raycast_culling(mesh, pts_world, cam_origin, norms_world, p_cam, n_cam, grid_res=512, z_eps=0.002, max_shell_depth_mm=25.0):
    """
    Robust Front-Facade Culling:
    Strictly enforces front-facing normals (p_cam * n_cam < -0.05) and Z-buffer depth layers.
    """
    facing = (p_cam * n_cam).sum(dim=-1) < -0.05
    if not facing.any():
        return torch.zeros(len(p_cam), dtype=torch.bool, device=p_cam.device)

    p_facing = p_cam[facing]
    z_facing = p_facing[:, 2]

    xy = p_facing[:, :2] / torch.clamp(p_facing[:, 2:3], min=1.0)
    xy_min, xy_max = xy.min(dim=0)[0], xy.max(dim=0)[0]
    xy_span = xy_max - xy_min + 1e-5

    u = ((xy[:, 0] - xy_min[0]) / xy_span[0] * (grid_res - 1)).long()
    v = ((xy[:, 1] - xy_min[1]) / xy_span[1] * (grid_res - 1)).long()
    u = torch.clamp(u, 0, grid_res - 1)
    v = torch.clamp(v, 0, grid_res - 1)
    flat_idx = v * grid_res + u

    sort_idx = torch.argsort(z_facing, descending=False)
    sorted_flat = flat_idx[sort_idx]
    sorted_z = z_facing[sort_idx]

    z_buffer = torch.full((grid_res * grid_res,), float('inf'), device=p_cam.device)
    z_buffer.scatter_reduce_(0, sorted_flat, sorted_z, reduce='amin', include_self=False)

    min_z_for_pts = z_buffer[flat_idx]
    depth_pass = (z_facing <= (min_z_for_pts + z_eps)) & (z_facing <= (min_z_for_pts + max_shell_depth_mm))

    final_mask = torch.zeros(len(p_cam), dtype=torch.bool, device=p_cam.device)
    final_mask[facing] = depth_pass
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
    closed = -F.max_pool2d(-dilated, kernel_size=3, stride=1, padding=1)
    return closed[0, 0]

# ==========================================
# 2. Image Processing Module
# ==========================================

def prepare_image_targets(image_path, device, K, dist, grid_res=256):
    img_bgr = cv2.imread(image_path)
    if img_bgr is None:
        raise FileNotFoundError(f"Failed to read {image_path}.")
        
    h, w = img_bgr.shape[:2]
    new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, (w, h), 1, (w, h))
    img_bgr = cv2.undistort(img_bgr, K, dist, None, new_K)
    
    x, y, w_roi, h_roi = roi
    if w_roi > 0 and h_roi > 0:
        img_bgr = img_bgr[y:y+h_roi, x:x+w_roi]
        new_K[0, 2] -= x
        new_K[1, 2] -= y
        
    input_rgb = cv2.cvtColor(img_bgr, cv2.COLOR_BGR2RGB)
    
    session = new_session('u2net')
    rgba = remove(input_rgb, session=session)
    alpha = rgba[:, :, 3]
    
    _, target_mask = cv2.threshold(alpha, 127, 255, cv2.THRESH_BINARY)
    if cv2.countNonZero(target_mask) == 0:
        raise ValueError("rembg failed to detect any foreground object.")
        
    H, W = target_mask.shape
    max_dim = float(max(H, W))

    y_idx, x_idx = np.where(target_mask > 0)
    target_2d = np.stack([(x_idx - W * 0.5) / (max_dim * 0.5), (y_idx - H * 0.5) / (max_dim * 0.5)], axis=-1)
    target_2d_gpu = torch.tensor(target_2d, dtype=torch.float32, device=device)

    contours, _ = cv2.findContours(target_mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    largest_contour = max(contours, key=cv2.contourArea).reshape(-1, 2)
    contour_2d = np.stack([(largest_contour[:, 0] - W * 0.5) / (max_dim * 0.5), (largest_contour[:, 1] - H * 0.5) / (max_dim * 0.5)], axis=-1)
    contour_2d_gpu = torch.tensor(contour_2d, dtype=torch.float32, device=device)

    dist_out = cv2.distanceTransform(255 - target_mask, cv2.DIST_L2, 5) / (max_dim * 0.5)
    dist_out = cv2.GaussianBlur(dist_out, (5, 5), 0)
    dist_out_gpu = torch.tensor(dist_out, dtype=torch.float32, device=device)

    gy_lin = torch.linspace(-1.0, 1.0, grid_res, device=device) * (max_dim / H)
    gx_lin = torch.linspace(-1.0, 1.0, grid_res, device=device) * (max_dim / W)
    grid_y, grid_x = torch.meshgrid(gy_lin, gx_lin, indexing='ij')
    sample_coords = torch.stack([grid_x, grid_y], dim=-1)[None, :, :, :]

    mask_tensor = torch.tensor(target_mask > 127, dtype=torch.float32, device=device)[None, None, :, :]
    target_grid_sharp = (F.grid_sample(mask_tensor, sample_coords, mode='bilinear', align_corners=False, padding_mode='zeros')[0, 0] > 0.5).float()

    return {
        "rgb": input_rgb, "W": W, "H": H, "max_dim": max_dim,
        "new_K": new_K,
        "target_2d_gpu": target_2d_gpu,
        "contour_2d_gpu": contour_2d_gpu,
        "dist_out_gpu": dist_out_gpu,
        "target_grid_sharp": target_grid_sharp
    }

# ==========================================
# 3. 3D Mesh Processing Module
# ==========================================

def get_base_centroid(mesh, up_axis=2, percentile=2.0):
    verts = mesh.vertices
    thresh = np.percentile(verts[:, up_axis], percentile)
    base_verts = verts[verts[:, up_axis] <= thresh]
    c = np.mean(base_verts, axis=0)
    c[up_axis] = np.median(base_verts[:, up_axis])
    return c.astype(np.float32)

def normalize_mesh_vertices(verts, base_c, up_axis, z_min_offset=None):
    v = (verts - base_c).astype(np.float32)
    if up_axis == 1:
        v = v[:, [0, 2, 1]]
    elif up_axis == 0:
        v = v[:, [1, 2, 0]]
    if z_min_offset is None:
        z_min_offset = v[:, 2].min()
    v[:, 2] -= z_min_offset
    return v, z_min_offset

def load_and_normalize_meshes_locked(gt_path, recon_path, device, sample_count=80000):
    gt_mesh = trimesh.load(gt_path)
    recon_mesh = trimesh.load(recon_path)

    up_axis = int(np.argmax(gt_mesh.extents))
    gt_base_c = get_base_centroid(gt_mesh, up_axis=up_axis)

    gt_mesh.process(validate=True)
    np.random.seed(42)
    random.seed(42)
    gt_pts_raw, gt_face_idx = trimesh.sample.sample_surface(gt_mesh, sample_count, seed=42)
    gt_normals_raw = gt_mesh.face_normals[gt_face_idx].astype(np.float32)

    gt_pts_raw, z_min_raw = normalize_mesh_vertices(gt_pts_raw, gt_base_c, up_axis, z_min_offset=None)
    gt_verts_norm, _ = normalize_mesh_vertices(gt_mesh.vertices, gt_base_c, up_axis, z_min_offset=z_min_raw)
    gt_tris_raw = gt_verts_norm[gt_mesh.faces[gt_face_idx]]

    if up_axis == 1:
        gt_normals_raw = gt_normals_raw[:, [0, 2, 1]]
    elif up_axis == 0:
        gt_normals_raw = gt_normals_raw[:, [1, 2, 0]]

    gt_pts_gpu = torch.tensor(gt_pts_raw, device=device, dtype=torch.float32)
    gt_normals_gpu = F.normalize(torch.tensor(gt_normals_raw, device=device, dtype=torch.float32), dim=-1)
    gt_tris_gpu = torch.tensor(gt_tris_raw, device=device, dtype=torch.float32)
    z_max = gt_pts_gpu[:, 2].max().item()

    recon_mesh.process(validate=True)
    np.random.seed(42)
    random.seed(42)
    recon_pts_raw, recon_face_idx = trimesh.sample.sample_surface(recon_mesh, sample_count, seed=42)
    recon_normals_raw = recon_mesh.face_normals[recon_face_idx].astype(np.float32)

    recon_pts_raw, _ = normalize_mesh_vertices(recon_pts_raw, gt_base_c, up_axis, z_min_offset=z_min_raw)
    recon_verts_norm, _ = normalize_mesh_vertices(recon_mesh.vertices, gt_base_c, up_axis, z_min_offset=z_min_raw)
    recon_tris_raw = recon_verts_norm[recon_mesh.faces[recon_face_idx]]

    if up_axis == 1:
        recon_normals_raw = recon_normals_raw[:, [0, 2, 1]]
    elif up_axis == 0:
        recon_normals_raw = recon_normals_raw[:, [1, 2, 0]]

    recon_pts_gpu = torch.tensor(recon_pts_raw, device=device, dtype=torch.float32)
    recon_normals_gpu = F.normalize(torch.tensor(recon_normals_raw, device=device, dtype=torch.float32), dim=-1)
    recon_tris_gpu = torch.tensor(recon_tris_raw, device=device, dtype=torch.float32)

    return {
        "gt_mesh": gt_mesh,
        "recon_mesh": recon_mesh,
        "gt_pts_gpu": gt_pts_gpu,
        "gt_normals_gpu": gt_normals_gpu,
        "gt_tris_gpu": gt_tris_gpu,
        "recon_pts_gpu": recon_pts_gpu,
        "recon_normals_gpu": recon_normals_gpu,
        "recon_tris_gpu": recon_tris_gpu,
        "z_max": z_max,
        "gt_base_c": gt_base_c,
    }

# ==========================================
# 4. Calibration-Seeded Raycast Optimizer
# ==========================================

def run_calibrated_optimization(gt_dict, img_dict, device, K, extrinsics_path, print_z, steps=150):
    calib = np.load(extrinsics_path)
    R_calib = torch.tensor(calib['R'], device=device, dtype=torch.float32)
    tvec_calib = torch.tensor(calib['tvec'].flatten(), device=device, dtype=torch.float32)
    
    C_w_calib = -R_calib.T @ tvec_calib
    
    recon_z_max = gt_dict['recon_pts_gpu'][:, 2].max().item()
    actual_print_z = float(print_z) if print_z is not None else recon_z_max
    est_h = float(np.clip(actual_print_z / gt_dict['z_max'], 0.01, 1.0))
    
    C_w_current = C_w_calib.clone()
    C_w_current[2] += actual_print_z
    
    target_2d_gpu = img_dict['target_2d_gpu']
    target_grid_sharp = img_dict['target_grid_sharp']
    contour_2d_gpu = img_dict['contour_2d_gpu']
    dist_out_gpu = img_dict['dist_out_gpu']
    W, H, max_dim = img_dict['W'], img_dict['H'], img_dict['max_dim']
    
    intrinsics_tensor = get_normalized_intrinsics(K, W, H, max_dim, device)

    mask_min, mask_max = target_2d_gpu.min(dim=0)[0], target_2d_gpu.max(dim=0)[0]
    mask_center = (mask_min + mask_max) * 0.5
    
    partition_mask = (gt_dict['gt_pts_gpu'][:, 2] <= (actual_print_z + 1e-4)) & (gt_dict['gt_pts_gpu'][:, 2] >= 0.2)
    active_pts = gt_dict['gt_pts_gpu'][partition_mask].clone()
    active_normals = gt_dict['gt_normals_gpu'][partition_mask].clone()

    # --- 1D Global Azimuth Grid Search ---
    best_iou = -1.0
    best_az_rad = 0.0
    
    with torch.no_grad():
        for test_az_deg in np.linspace(0.0, 359.0, 360):
            test_az_rad = np.radians(test_az_deg)
            cos_d, sin_d = np.cos(test_az_rad), np.sin(test_az_rad)
            R_z_obj = torch.tensor([
                [cos_d, -sin_d, 0.0],
                [sin_d,  cos_d, 0.0],
                [0.0,    0.0,   1.0]
            ], device=device, dtype=torch.float32)
            
            pts_rot = active_pts @ R_z_obj.T
            n_rot = active_normals @ R_z_obj.T
            
            p_cam = (pts_rot - C_w_current) @ R_calib.T
            n_cam = n_rot @ R_calib.T
            
            front_mask = p_cam[:, 2] > 1.0
            if not front_mask.any(): continue
            
            z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
            px = intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth) + intrinsics_tensor[2]
            py = intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth) + intrinsics_tensor[3]
            p_2d = torch.cat([px, py], dim=-1)
            
            raycast_mask = (p_cam * n_cam).sum(dim=-1) < -0.05
            valid_mask = front_mask & raycast_mask
            
            p_2d_vis = p_2d[valid_mask]
            if len(p_2d_vis) < 100: continue
            
            p_min, p_max = p_2d_vis.min(dim=0)[0], p_2d_vis.max(dim=0)[0]
            tr_x = mask_center[0] - ((p_min[0] + p_max[0]) * 0.5)
            tr_y = mask_max[1] - p_max[1]
            tr = torch.tensor([tr_x, tr_y], device=device, dtype=torch.float32)
            
            proj = p_2d_vis + tr
            slice_mask = proj[:, 1] >= (mask_min[1] - 0.01)
            valid_p_2d = proj[slice_mask]
            
            if len(valid_p_2d) < 100: continue
            
            pred_mask = rasterize_sharp_mask(valid_p_2d)
            inter = (pred_mask * target_grid_sharp).sum()
            union = (pred_mask + target_grid_sharp - pred_mask * target_grid_sharp).sum() + 1e-6
            iou = (inter / union).item()

            if iou > best_iou:
                best_iou = iou
                best_az_rad = test_az_rad

    # --- Fine Sub-Pixel Optimization ---
    delta_azim = torch.tensor(best_az_rad, device=device, dtype=torch.float32, requires_grad=True)
    delta_pitch = torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True)
    delta_roll = torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True)

    with torch.no_grad():
        cos_d, sin_d = np.cos(best_az_rad), np.sin(best_az_rad)
        R_z_obj = torch.tensor([
            [cos_d, -sin_d, 0.0],
            [sin_d,  cos_d, 0.0],
            [0.0,    0.0,   1.0]
        ], device=device, dtype=torch.float32)
        
        pts_rot0 = active_pts @ R_z_obj.T
        p_cam0 = (pts_rot0 - C_w_current) @ R_calib.T
        z_depth = torch.clamp(p_cam0[:, 2:3], min=1.0)
        px0 = intrinsics_tensor[0] * (p_cam0[:, 0:1] / z_depth) + intrinsics_tensor[2]
        py0 = intrinsics_tensor[1] * (p_cam0[:, 1:2] / z_depth) + intrinsics_tensor[3]
        p0 = torch.cat([px0, py0], dim=-1)
        
        p0_min, p0_max = p0.min(dim=0)[0], p0.max(dim=0)[0]
        init_trans_x = mask_center[0] - ((p0_min[0] + p0_max[0]) * 0.5)
        init_trans_y = mask_max[1] - p0_max[1]
        init_trans = torch.tensor([init_trans_x, init_trans_y], device=device, dtype=torch.float32)

    trans_2d = init_trans.clone().detach().requires_grad_(True)

    optimizer = torch.optim.Adam([
        {'params': [delta_azim], 'lr': 0.01},
        {'params': [delta_pitch], 'lr': 0.001},
        {'params': [delta_roll], 'lr': 0.001},
        {'params': [trans_2d], 'lr': 0.01}
    ])

    scheduler = torch.optim.lr_scheduler.CosineAnnealingLR(optimizer, T_max=steps, eta_min=1e-5)

    pts_opt_sub = active_pts[::15]
    n_opt_sub = active_normals[::15]
    target_opt_sub = target_2d_gpu[::20]

    for step in range(steps):
        optimizer.zero_grad()
        
        cos_d = torch.cos(delta_azim)
        sin_d = torch.sin(delta_azim)
        zero = torch.tensor(0.0, device=device)
        one = torch.tensor(1.0, device=device)
        
        R_z_obj = torch.stack([
            torch.stack([cos_d, -sin_d, zero]),
            torch.stack([sin_d,  cos_d, zero]),
            torch.stack([zero,   zero,   one])
        ])

        cp, sp = torch.cos(delta_pitch), torch.sin(delta_pitch)
        cr, sr = torch.cos(delta_roll), torch.sin(delta_roll)
        R_pitch = torch.stack([
            torch.stack([one, zero, zero]),
            torch.stack([zero, cp, -sp]),
            torch.stack([zero, sp, cp])
        ])
        R_roll = torch.stack([
            torch.stack([cr, -sr, zero]),
            torch.stack([sr, cr, zero]),
            torch.stack([zero, zero, one])
        ])
        R_correction = R_roll @ R_pitch
        
        pts_rot = pts_opt_sub @ (R_correction @ R_z_obj).T
        n_rot = n_opt_sub @ (R_correction @ R_z_obj).T
        
        p_cam = (pts_rot - C_w_current) @ R_calib.T
        n_cam = n_rot @ R_calib.T
        
        z_depth = torch.clamp(p_cam[:, 2:3], min=0.5)
        px = intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth) + intrinsics_tensor[2]
        py = intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth) + intrinsics_tensor[3]
        proj_2d = torch.cat([px, py], dim=-1) + trans_2d

        visible_mask = (p_cam * n_cam).sum(dim=-1) < -0.05
        proj_2d_vis = proj_2d[visible_mask]

        if len(proj_2d_vis) < 50:
            proj_2d_vis = proj_2d

        d_contour = torch.cdist(proj_2d_vis, contour_2d_gpu, p=2)
        contour_pull_loss = d_contour.min(dim=0)[0].mean()

        gx_norm = proj_2d_vis[:, 0] * (max_dim / W)
        gy_norm = proj_2d_vis[:, 1] * (max_dim / H)
        
        x_pix = (gx_norm + 1.0) * 0.5 * (W - 1)
        y_pix = (gy_norm + 1.0) * 0.5 * (H - 1)
        
        x0 = torch.clamp(torch.floor(x_pix).long(), 0, W - 1)
        x1 = torch.clamp(x0 + 1, 0, W - 1)
        y0 = torch.clamp(torch.floor(y_pix).long(), 0, H - 1)
        y1 = torch.clamp(y0 + 1, 0, H - 1)
        
        wa = (x1.float() - x_pix) * (y1.float() - y_pix)
        wb = (x1.float() - x_pix) * (y_pix - y0.float())
        wc = (x_pix - x0.float()) * (y1.float() - y_pix)
        wd = (x_pix - x0.float()) * (y_pix - y0.float())
        
        outside_loss = (
            wa * dist_out_gpu[y0, x0] +
            wb * dist_out_gpu[y1, x0] +
            wc * dist_out_gpu[y0, x1] +
            wd * dist_out_gpu[y1, x1]
        ).mean()

        d_interior = torch.cdist(proj_2d_vis, target_opt_sub, p=2)
        interior_loss = d_interior.min(dim=0)[0].mean() + 0.5 * d_interior.min(dim=1)[0].mean()

        reg_loss = 2.0 * (delta_pitch**2 + delta_roll**2)

        loss = 2.0 * contour_pull_loss + 1.5 * outside_loss + 0.2 * interior_loss + reg_loss
        loss.backward()
        optimizer.step()
        scheduler.step()
    
    final_azim_deg = torch.rad2deg(delta_azim).item() % 360.0
    
    cos_d, sin_d = torch.cos(delta_azim), torch.sin(delta_azim)
    zero, one = torch.tensor(0.0, device=device), torch.tensor(1.0, device=device)
    R_z_obj = torch.stack([
        torch.stack([cos_d, -sin_d, zero]),
        torch.stack([sin_d,  cos_d, zero]),
        torch.stack([zero,   zero,   one])
    ])
    cp, sp = torch.cos(delta_pitch), torch.sin(delta_pitch)
    cr, sr = torch.cos(delta_roll), torch.sin(delta_roll)
    R_pitch = torch.stack([
        torch.stack([one, zero, zero]),
        torch.stack([zero, cp, -sp]),
        torch.stack([zero, sp, cp])
    ])
    R_roll = torch.stack([
        torch.stack([cr, -sr, zero]),
        torch.stack([sr, cr, zero]),
        torch.stack([zero, zero, one])
    ])
    R_total = R_roll @ R_pitch @ R_z_obj

    return {
        "est_h": est_h,
        "actual_print_z": actual_print_z,
        "resolved_azimuth_deg": round(final_azim_deg, 2),
        "R_total": R_total.detach(),
        "R_calib": R_calib,
        "C_w_current": C_w_current,
        "trans_2d": trans_2d.detach(),
        "intrinsics": intrinsics_tensor.detach()
    }

# ==========================================
# 5. Visible Surface Scoring & Visualization Module
# ==========================================

def closest_point_on_segment(p, a, b):
    ab = b - a
    ap = p - a
    t = (ap * ab).sum(dim=-1, keepdim=True) / ((ab * ab).sum(dim=-1, keepdim=True) + 1e-12)
    t = torch.clamp(t, 0.0, 1.0)
    return a + t * ab

def compute_batched_point_to_triangle_dft(src_pts, tgt_pts, tgt_tris, tgt_normals=None, chunk_size=2048, k_candidates=8):
    src_pts = src_pts.to(torch.float64)
    tgt_pts = tgt_pts.to(torch.float64)
    tgt_tris = tgt_tris.to(torch.float64)
    if tgt_normals is not None:
        tgt_normals = tgt_normals.to(torch.float64)

    min_dists = []
    signed_dists = []
    k = min(k_candidates, len(tgt_pts))

    for i in range(0, len(src_pts), chunk_size):
        p_chunk = src_pts[i:i + chunk_size]
        dist_mat = torch.cdist(p_chunk, tgt_pts, p=2.0)
        topk_d, topk_idx = torch.topk(dist_mat, k=k, dim=1, largest=False)

        cand_tris = tgt_tris[topk_idx]
        a = cand_tris[:, :, 0, :]
        b = cand_tris[:, :, 1, :]
        c = cand_tris[:, :, 2, :]
        p = p_chunk[:, None, :].expand(-1, k, -1)

        v0 = b - a
        v1 = c - a
        v2 = p - a

        d00 = (v0 * v0).sum(dim=-1)
        d01 = (v0 * v1).sum(dim=-1)
        d11 = (v1 * v1).sum(dim=-1)
        d20 = (v2 * v0).sum(dim=-1)
        d21 = (v2 * v1).sum(dim=-1)

        denom = d00 * d11 - d01 * d01
        v_bary = (d11 * d20 - d01 * d21) / (denom + 1e-16)
        w_bary = (d00 * d21 - d01 * d20) / (denom + 1e-16)
        u_bary = 1.0 - v_bary - w_bary

        q_plane = a + v_bary.unsqueeze(-1) * v0 + w_bary.unsqueeze(-1) * v1
        inside_tri = (u_bary >= -1e-9) & (v_bary >= -1e-9) & (w_bary >= -1e-9) & (denom > 1e-14)

        q_ab = closest_point_on_segment(p, a, b)
        q_bc = closest_point_on_segment(p, b, c)
        q_ca = closest_point_on_segment(p, c, a)

        d_ab = torch.norm(p - q_ab, dim=-1)
        d_bc = torch.norm(p - q_bc, dim=-1)
        d_ca = torch.norm(p - q_ca, dim=-1)

        d_edge, edge_choice = torch.stack([d_ab, d_bc, d_ca], dim=-1).min(dim=-1)
        q_edges = torch.stack([q_ab, q_bc, q_ca], dim=-2)
        q_edge_best = torch.gather(q_edges, 2, edge_choice[:, :, None, None].expand(-1, -1, 1, 3)).squeeze(2)

        q_tri_closest = torch.where(inside_tri.unsqueeze(-1), q_plane, q_edge_best)
        d_tri = torch.norm(p - q_tri_closest, dim=-1)

        cand_pts = tgt_pts[topk_idx]
        use_sample = topk_d < d_tri
        d_cand_final = torch.where(use_sample, topk_d, d_tri)
        q_cand_final = torch.where(use_sample.unsqueeze(-1), cand_pts, q_tri_closest)

        d_min, best_k_idx = d_cand_final.min(dim=1)
        d_min = torch.where(d_min < 1e-10, torch.zeros_like(d_min), d_min)
        min_dists.append(d_min)

        if tgt_normals is not None:
            cand_norms = tgt_normals[topk_idx]
            best_idx_exp = best_k_idx[:, None, None].expand(-1, 1, 3)
            q_best = torch.gather(q_cand_final, 1, best_idx_exp).squeeze(1)
            n_best = torch.gather(cand_norms, 1, best_idx_exp).squeeze(1)
            s_dist = ((p_chunk - q_best) * n_best).sum(dim=-1)
            s_dist = torch.where(torch.abs(s_dist) < 1e-10, torch.zeros_like(s_dist), s_dist)
            signed_dists.append(s_dist)

    dft_unsigned = torch.cat(min_dists, dim=0).to(torch.float32)
    dft_signed = torch.cat(signed_dists, dim=0).to(torch.float32) if tgt_normals is not None else None
    return dft_unsigned, dft_signed


def rasterize_visible_depth_and_mask(proj_2d_vis, z_vis, grid_res=256):
    device = proj_2d_vis.device
    u = ((proj_2d_vis[:, 0] + 1.0) * 0.5 * (grid_res - 1)).long()
    v = ((proj_2d_vis[:, 1] + 1.0) * 0.5 * (grid_res - 1)).long()
    valid = (u >= 0) & (u < grid_res) & (v >= 0) & (v < grid_res)

    u, v, z = u[valid], v[valid], z_vis[valid]
    flat_idx = v * grid_res + u

    canvas = torch.zeros((grid_res * grid_res,), dtype=torch.float32, device=device)
    canvas.index_fill_(0, flat_idx, 1.0)
    canvas_2d = canvas.view(1, 1, grid_res, grid_res)
    dilated_mask = F.max_pool2d(canvas_2d, kernel_size=3, stride=1, padding=1)
    closed_mask = (-F.max_pool2d(-dilated_mask, kernel_size=3, stride=1, padding=1))[0, 0]

    sort_idx = torch.argsort(z, descending=True)
    z_buf = torch.full((grid_res * grid_res,), float('inf'), dtype=torch.float32, device=device)
    z_buf[flat_idx[sort_idx]] = z[sort_idx]
    z_map = z_buf.view(1, 1, grid_res, grid_res)

    z_dilated = -F.max_pool2d(-z_map, kernel_size=3, stride=1, padding=1)
    z_filled = torch.where(torch.isinf(z_map), z_dilated, z_map)[0, 0]

    valid_depth_mask = (closed_mask > 0.5) & (~torch.isinf(z_filled))
    return closed_mask, z_filled, valid_depth_mask


def compute_ssim_pytorch(img1, img2, data_range, window_size=11, sigma=1.5):
    device = img1.device
    coords = torch.arange(window_size, dtype=torch.float32, device=device) - window_size // 2
    g = torch.exp(-(coords ** 2) / (2 * sigma ** 2))
    g = g / g.sum()
    window = (g[:, None] * g[None, :])[None, None, :, :]

    x = img1[None, None, :, :]
    y = img2[None, None, :, :]
    pad = window_size // 2

    mu_x = F.conv2d(x, window, padding=pad)
    mu_y = F.conv2d(y, window, padding=pad)

    mu_x_sq = mu_x ** 2
    mu_y_sq = mu_y ** 2
    mu_xy = mu_x * mu_y

    sigma_x_sq = torch.clamp(F.conv2d(x * x, window, padding=pad) - mu_x_sq, min=0.0)
    sigma_y_sq = torch.clamp(F.conv2d(y * y, window, padding=pad) - mu_y_sq, min=0.0)
    sigma_xy = F.conv2d(x * y, window, padding=pad) - mu_xy

    C1 = (0.01 * data_range) ** 2
    C2 = (0.03 * data_range) ** 2

    ssim_map = ((2.0 * mu_xy + C1) * (2.0 * sigma_xy + C2)) / (
        (mu_x_sq + mu_y_sq + C1) * (sigma_x_sq + sigma_y_sq + C2) + 1e-12
    )
    return float(torch.clamp(ssim_map.mean(), 0.0, 1.0).item())


def evaluate_visible_surface_metrics(final_params, gt_dict, img_dict, device, grid_res=256):
    recon_mesh = gt_dict['recon_mesh']
    gt_mesh = gt_dict['gt_mesh']

    with torch.no_grad():
        R_total = final_params['R_total']
        R_calib = final_params['R_calib']
        C_w_current = final_params['C_w_current']
        trans_2d = final_params['trans_2d']
        intrinsics = final_params['intrinsics']
        cam_origin_world = C_w_current.cpu().numpy()

        # 1. Rotate and align meshes into world position first
        R_np = R_total.cpu().numpy()
        C_np = C_w_current.cpu().numpy()

        recon_mesh_aligned = recon_mesh.copy()
        recon_verts_aligned = (recon_mesh_aligned.vertices - gt_dict['gt_base_c']) @ R_np.T + C_np
        recon_mesh_aligned.vertices = recon_verts_aligned
        recon_mesh_aligned.fill_holes()

        gt_mesh_aligned = gt_mesh.copy()
        gt_verts_aligned = (gt_mesh_aligned.vertices - gt_dict['gt_base_c']) @ R_np.T + C_np
        gt_mesh_aligned.vertices = gt_verts_aligned
        gt_mesh_aligned.fill_holes()

        # 2. Sample surface points on the aligned & filled meshes
        np.random.seed(42)
        random.seed(42)
        recon_pts_raw, recon_face_idx = trimesh.sample.sample_surface(recon_mesh_aligned, 80000, seed=42)
        recon_normals_raw = recon_mesh_aligned.face_normals[recon_face_idx].astype(np.float32)

        recon_pts_gpu = torch.tensor(recon_pts_raw, device=device, dtype=torch.float32)
        recon_normals_gpu = F.normalize(torch.tensor(recon_normals_raw, device=device, dtype=torch.float32), dim=-1)
        recon_tris_gpu = torch.tensor(recon_mesh_aligned.vertices[recon_mesh_aligned.faces[recon_face_idx]], device=device, dtype=torch.float32)

        gt_pts_raw, gt_face_idx = trimesh.sample.sample_surface(gt_mesh_aligned, 80000, seed=42)
        gt_normals_raw = gt_mesh_aligned.face_normals[gt_face_idx].astype(np.float32)

        gt_pts_gpu = torch.tensor(gt_pts_raw, device=device, dtype=torch.float32)
        gt_normals_gpu = F.normalize(torch.tensor(gt_normals_raw, device=device, dtype=torch.float32), dim=-1)
        gt_tris_gpu = torch.tensor(gt_mesh_aligned.vertices[gt_mesh_aligned.faces[gt_face_idx]], device=device, dtype=torch.float32)

        z_limit = final_params['actual_print_z'] + 1e-4
        z_floor = 0.2

        gt_part_mask = (gt_pts_gpu[:, 2] <= z_limit) & (gt_pts_gpu[:, 2] >= z_floor)
        rec_part_mask = (recon_pts_gpu[:, 2] <= z_limit) & (recon_pts_gpu[:, 2] >= z_floor)

        active_gt_pts = gt_pts_gpu[gt_part_mask].clone()
        active_gt_normals = gt_normals_gpu[gt_part_mask].clone()
        active_gt_tris = gt_tris_gpu[gt_part_mask].clone()

        active_rec_pts = recon_pts_gpu[rec_part_mask].clone()
        active_rec_normals = recon_normals_gpu[rec_part_mask].clone()
        active_rec_tris = recon_tris_gpu[rec_part_mask].clone()

        def transform_to_cam(pts, normals, tris):
            pts_world = pts
            p_cam = (pts - C_w_current) @ R_calib.T
            n_cam = normals @ R_calib.T
            tris_cam = torch.matmul(tris - C_w_current[None, None, :], R_calib.T)

            z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
            px = intrinsics[0] * (p_cam[:, 0:1] / z_depth) + intrinsics[2]
            py = intrinsics[1] * (p_cam[:, 1:2] / z_depth) + intrinsics[3]
            proj_norm = torch.cat([px, py], dim=-1) + trans_2d
            return pts_world, normals, p_cam, n_cam, tris_cam, proj_norm

        pts_w_gt, norms_w_gt, p_cam_gt, n_cam_gt, tris_cam_gt, proj_gt = transform_to_cam(
            active_gt_pts, active_gt_normals, active_gt_tris
        )
        pts_w_rec, norms_w_rec, p_cam_rec, n_cam_rec, tris_cam_rec, proj_rec = transform_to_cam(
            active_rec_pts, active_rec_normals, active_rec_tris
        )

        # 3. Raycast from camera perspective
        cam_origin_tensor = torch.tensor(cam_origin_world, device=device, dtype=torch.float32)
        vis_gt = exact_trimesh_raycast_culling(
            None, pts_w_gt, cam_origin_tensor, norms_w_gt, p_cam_gt, n_cam_gt, grid_res=512, max_shell_depth_mm=25.0
        )
        vis_rec = exact_trimesh_raycast_culling(
            None, pts_w_rec, cam_origin_tensor, norms_w_rec, p_cam_rec, n_cam_rec, grid_res=512, max_shell_depth_mm=25.0
        )

        p_cam_gt_vis, n_cam_gt_vis, tris_cam_gt_vis, proj_gt_vis = (
            p_cam_gt[vis_gt], n_cam_gt[vis_gt], tris_cam_gt[vis_gt], proj_gt[vis_gt]
        )
        p_cam_rec_vis, n_cam_rec_vis, tris_cam_rec_vis, proj_rec_vis = (
            p_cam_rec[vis_rec], n_cam_rec[vis_rec], tris_cam_rec[vis_rec], proj_rec[vis_rec]
        )

        dft_rec_to_gt, dft_signed = compute_batched_point_to_triangle_dft(
            p_cam_rec_vis, p_cam_gt_vis, tris_cam_gt_vis, tgt_normals=n_cam_gt_vis
        )
        dft_gt_to_rec, _ = compute_batched_point_to_triangle_dft(
            p_cam_gt_vis, p_cam_rec_vis, tris_cam_rec_vis
        )

        dft_mean_um = dft_rec_to_gt.mean().item() * 1000.0
        dft_median_um = dft_rec_to_gt.median().item() * 1000.0
        dft_rmse_um = torch.sqrt((dft_rec_to_gt ** 2).mean()).item() * 1000.0
        dft_p95_um = torch.quantile(dft_rec_to_gt, 0.95).item() * 1000.0
        dft_completeness_um = dft_gt_to_rec.mean().item() * 1000.0
        dft_symmetric_um = 0.5 * (dft_mean_um + dft_completeness_um)
        dft_signed_mean_um = dft_signed.mean().item() * 1000.0

        mask_gt, z_map_gt, valid_gt = rasterize_visible_depth_and_mask(
            proj_gt_vis, p_cam_gt_vis[:, 2], grid_res=grid_res
        )
        mask_rec, z_map_rec, valid_rec = rasterize_visible_depth_and_mask(
            proj_rec_vis, p_cam_rec_vis[:, 2], grid_res=grid_res
        )
        target_img_mask = img_dict['target_grid_sharp']

        def calc_iou(m1, m2):
            inter = (m1 * m2).sum()
            union = (m1 + m2 - m1 * m2).sum()
            return (inter / union).item() if union > 0 else 1.0

        iou_recon_vs_gt = calc_iou(mask_rec, mask_gt)
        iou_gt_vs_img = calc_iou(mask_gt, target_img_mask)
        iou_recon_vs_img = calc_iou(mask_rec, target_img_mask)

        overlap_mask = valid_gt & valid_rec
        union_mask = valid_gt | valid_rec

        z_back = max(
            z_map_gt[valid_gt].max().item() if valid_gt.any() else 1.0,
            z_map_rec[valid_rec].max().item() if valid_rec.any() else 1.0
        )
        z_front = z_map_gt[valid_gt].min().item() if valid_gt.any() else 0.0
        relief_range = max(z_back - z_front, 1.0)

        relief_gt = torch.zeros((grid_res, grid_res), dtype=torch.float32, device=device)
        relief_rec = torch.zeros((grid_res, grid_res), dtype=torch.float32, device=device)
        relief_gt[valid_gt] = torch.clamp(z_back - z_map_gt[valid_gt], min=0.0)
        relief_rec[valid_rec] = torch.clamp(z_back - z_map_rec[valid_rec], min=0.0)

        if overlap_mask.any():
            depth_mae_overlap_um = torch.abs(z_map_rec[overlap_mask] - z_map_gt[overlap_mask]).mean().item() * 1000.0
        else:
            depth_mae_overlap_um = float('nan')

        abs_diff_union = torch.abs(relief_rec[union_mask] - relief_gt[union_mask])
        relief_mae_union_um = abs_diff_union.mean().item() * 1000.0
        relief_mse_union = ((relief_rec[union_mask] - relief_gt[union_mask]) ** 2).mean().item()

        psnr_db = 100.0 if relief_mse_union <= 1e-10 else min(100.0, float(10.0 * np.log10((relief_range ** 2) / relief_mse_union)))

        vy, vx = torch.where(union_mask)
        y0, y1 = max(0, vy.min().item() - 6), min(grid_res, vy.max().item() + 7)
        x0, x1 = max(0, vx.min().item() - 6), min(grid_res, vx.max().item() + 7)
        ssim_score = compute_ssim_pytorch(
            relief_gt[y0:y1, x0:x1],
            relief_rec[y0:y1, x0:x1],
            data_range=relief_range
        )

    metrics = {
        "Actual_Print_Z_mm": round(final_params['actual_print_z'], 3),
        "Resolved_Azimuth_deg": round(final_params['resolved_azimuth_deg'], 2),
        "DFT_Recon_to_GT_Mean_um": round(dft_mean_um, 2),
        "DFT_Recon_to_GT_Median_um": round(dft_median_um, 2),
        "DFT_Recon_to_GT_RMSE_um": round(dft_rmse_um, 2),
        "DFT_Recon_to_GT_P95_um": round(dft_p95_um, 2),
        "DFT_GT_to_Recon_Mean_um": round(dft_completeness_um, 2),
        "DFT_Symmetric_Chamfer_um": round(dft_symmetric_um, 2),
        "DFT_Signed_Mean_um": round(dft_signed_mean_um, 2),
        "Depth_MAE_Overlap_um": round(depth_mae_overlap_um, 2),
        "Relief_MAE_Union_um": round(relief_mae_union_um, 2),
        "PSNR_dB": round(float(psnr_db), 2),
        "SSIM": round(float(ssim_score), 4),
        "IoU_Recon_vs_GT": round(iou_recon_vs_gt, 4),
        "IoU_GT_vs_Img": round(iou_gt_vs_img, 4),
        "IoU_Recon_vs_Img": round(iou_recon_vs_img, 4),
    }

    vis_payload = {
        "proj_gt_vis": proj_gt_vis,
        "proj_rec_vis": proj_rec_vis,
        "dft_per_point_um": dft_rec_to_gt * 1000.0
    }
    return metrics, vis_payload


def project_and_visualize(
    final_params, gt_dict, img_dict, device,
    output_path=None, metrics_out=None, run_metadata=None
):
    metrics, vis_payload = evaluate_visible_surface_metrics(final_params, gt_dict, img_dict, device)

    if run_metadata:
        metrics = {**run_metadata, **metrics}

    if metrics_out:
        os.makedirs(os.path.dirname(os.path.abspath(metrics_out)), exist_ok=True)
        if metrics_out.endswith('.json'):
            with open(metrics_out, 'w') as f:
                json.dump(metrics, f, indent=4)
        elif metrics_out.endswith('.csv'):
            file_exists = os.path.exists(metrics_out)
            with open(metrics_out, 'a', newline='') as f:
                writer = csv.DictWriter(f, fieldnames=list(metrics.keys()))
                if not file_exists:
                    writer.writeheader()
                writer.writerow(metrics)
        print(f"Results were saved to {metrics_out}")

    W, H, max_dim = img_dict['W'], img_dict['H'], img_dict['max_dim']
    bg_img = img_dict['rgb']

    proj_gt = vis_payload['proj_gt_vis']
    proj_rec = vis_payload['proj_rec_vis']
    dft_um = vis_payload['dft_per_point_um'].cpu().numpy()

    px_gt = (proj_gt[:, 0] * (max_dim * 0.5) + (W * 0.5)).cpu().numpy()
    py_gt = (proj_gt[:, 1] * (max_dim * 0.5) + (H * 0.5)).cpu().numpy()
    px_rec = (proj_rec[:, 0] * (max_dim * 0.5) + (W * 0.5)).cpu().numpy()
    py_rec = (proj_rec[:, 1] * (max_dim * 0.5) + (H * 0.5)).cpu().numpy()

    fig, (ax1, ax2, ax3, ax4) = plt.subplots(1, 4, figsize=(24, 7.5))

    ax1.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax1.set_xlim(0, W); ax1.set_ylim(H, 0)
    ax1.set_title("Raw Undistorted 2D Image", fontsize=13, pad=15)

    ax2.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax2.scatter(px_gt, py_gt, s=0.075, c='dodgerblue', alpha=0.8, label='Ground Truth Partition')
    ax2.set_xlim(0, W); ax2.set_ylim(H, 0)
    ax2.set_title("Raycasted GT Projection", fontsize=13, pad=30)
    ax2.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize='small', framealpha=0.9)

    ax3.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax3.scatter(px_gt, py_gt, s=0.075, c='dodgerblue', alpha=0.4, label='Ground Truth Partition')
    ax3.scatter(px_rec, py_rec, s=0.075, c='red', alpha=0.6, label='Reconstruction')
    ax3.set_xlim(0, W); ax3.set_ylim(H, 0)
    ax3.set_title("Solid GT + Recon Overlay", fontsize=13, pad=30)
    ax3.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize='small', framealpha=0.9)

    ax4.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest', alpha=0.35)
    vmax_dft = max(float(np.percentile(dft_um, 95)), 1.0)
    sc = ax4.scatter(px_rec, py_rec, s=0.15, c=dft_um, cmap='inferno', vmin=0.0, vmax=vmax_dft, alpha=0.9)
    ax4.set_xlim(0, W); ax4.set_ylim(H, 0)
    ax4.set_title("Visible 3D DFT Heatmap (μm)", fontsize=13, pad=15)
    cbar = plt.colorbar(sc, ax=ax4, fraction=0.046, pad=0.02)
    cbar.set_label("Distance-From-Target (μm)", fontsize=10)

    for ax in [ax1, ax2, ax3, ax4]:
        ax.set_frame_on(False)
        ax.get_xaxis().set_visible(False)
        ax.get_yaxis().set_visible(False)
        for spine in ax.spines.values():
            spine.set_visible(False)

    summary_text = (
        f"Visible 3D DFT (Mean): {metrics['DFT_Recon_to_GT_Mean_um']:.0f} μm  |  "
        f"DFT (P95): {metrics['DFT_Recon_to_GT_P95_um']:.0f} μm  |  "
        f"Symmetric DFT: {metrics['DFT_Symmetric_Chamfer_um']:.0f} μm  |  "
        f"2.5D Depth MAE: {metrics['Depth_MAE_Overlap_um']:.0f} μm  |  "
        f"PSNR: {metrics['PSNR_dB']:.2f} dB  |  "
        f"SSIM: {metrics['SSIM']:.4f}  |  "
        f"IoU (Recon/GT): {metrics['IoU_Recon_vs_GT']*100:.1f}%"
    )
    fig.suptitle(summary_text, fontsize=12, fontweight='bold', y=0.96)
    plt.subplots_adjust(left=0.02, right=0.96, top=0.82, bottom=0.02, wspace=0.08)

    if output_path:
        os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
        plt.savefig(output_path, dpi=150, bbox_inches='tight')
        if not metrics_out:
            print(f"Results were saved to {output_path}")

    plt.close()
    return metrics

# ==========================================
# 6. Main Orchestrator
# ==========================================

def main():
    os.environ['CUBLAS_WORKSPACE_CONFIG'] = ':4096:8' 
    torch.use_deterministic_algorithms(True, warn_only=False)
    
    os.environ['PYTHONHASHSEED'] = '42'
    random.seed(42)
    np.random.seed(42)
    torch.manual_seed(42)
    if torch.cuda.is_available():
        torch.cuda.manual_seed_all(42)
        torch.backends.cudnn.deterministic = True
        torch.backends.cudnn.benchmark = False

    parser = argparse.ArgumentParser(description="Deterministic Raycast-Seeded 3D-to-2D Pose Alignment & Visible Surface Scoring")
    parser.add_argument("--img", type=str, required=True, help="Target 2D image")
    parser.add_argument("--gt", type=str, required=True, help="Aligned GT mesh (Full STL)")
    parser.add_argument("--recon", type=str, required=True, help="Aligned Recon mesh (Partial STL)")
    parser.add_argument("--k_matrix", type=str, required=True, help="Path to camera_matrix.npy")
    parser.add_argument("--dist_coeff", type=str, required=True, help="Path to dist_coeffs.npy")
    parser.add_argument("--extrinsics", type=str, required=True, help="Path to checkerboard extrinsics.npz")
    parser.add_argument("--print_z", type=float, default=None, help="Exact calculated Z-travel based on layer height")
    parser.add_argument("--output", type=str, default=None, help="Save path for visualization plot")
    parser.add_argument("--metrics_out", type=str, default=None, help="Save path for metrics (.json or .csv)")
    args = parser.parse_args()

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    def load_calib_array(path):
        if not os.path.exists(path): raise FileNotFoundError(f"Missing {path}")
        return np.load(path) if path.endswith('.npy') else np.loadtxt(path)

    K = load_calib_array(args.k_matrix).astype(np.float32)
    dist = load_calib_array(args.dist_coeff).astype(np.float32)

    img_dict = prepare_image_targets(args.img, device, K, dist)
    gt_dict = load_and_normalize_meshes_locked(args.gt, args.recon, device)
    
    final_params = run_calibrated_optimization(
        gt_dict, img_dict, device, img_dict['new_K'], args.extrinsics, args.print_z
    )
    
    run_metadata = {
        "Image_File": os.path.basename(args.img),
        "GT_Mesh": os.path.basename(args.gt),
        "Recon_Mesh": os.path.basename(args.recon),
    }

    project_and_visualize(
        final_params, gt_dict, img_dict, device,
        output_path=args.output,
        metrics_out=args.metrics_out,
        run_metadata=run_metadata
    )

if __name__ == "__main__":
    main()