import os
import argparse
import numpy as np
import torch
import torch.nn.functional as F
import trimesh
import cv2
import matplotlib.pyplot as plt
from rembg import remove, new_session
import random

# ==========================================
# 1. Camera Math & Raycasting Module
# ==========================================

def get_normalized_intrinsics(K, W, H, max_dim, device):
    fx = K[0, 0] / (max_dim * 0.5)
    fy = K[1, 1] / (max_dim * 0.5)
    cx = (K[0, 2] - W * 0.5) / (max_dim * 0.5)
    cy = (K[1, 2] - H * 0.5) / (max_dim * 0.5)
    return torch.tensor([fx, fy, cx, cy], dtype=torch.float32, device=device)

def point_cloud_raycast_culling(p_cam, n_cam, p_2d, grid_res=256, z_eps=0.08):
    ray_dirs = p_cam / (torch.norm(p_cam, dim=-1, keepdim=True) + 1e-8)
    facing_camera = (ray_dirs * n_cam).sum(dim=-1) < 0.15

    if not facing_camera.any():
        return facing_camera

    p_2d_facing = p_2d[facing_camera]
    z_facing = p_cam[facing_camera, 2]

    p_min, p_max = p_2d.min(dim=0)[0], p_2d.max(dim=0)[0]
    p_span = p_max - p_min + 1e-5
    
    u = ((p_2d_facing[:, 0] - p_min[0]) / p_span[0] * (grid_res - 1)).long()
    v = ((p_2d_facing[:, 1] - p_min[1]) / p_span[1] * (grid_res - 1)).long()
    
    u = torch.clamp(u, 0, grid_res - 1)
    v = torch.clamp(v, 0, grid_res - 1)
    flat_indices = v * grid_res + u

    sort_idx = torch.argsort(z_facing, descending=True)
    sorted_flat_indices = flat_indices[sort_idx]
    sorted_z = z_facing[sort_idx]

    z_buffer = torch.full((grid_res * grid_res,), float('inf'), device=p_cam.device)
    z_buffer[sorted_flat_indices] = sorted_z

    min_z_for_points = z_buffer[flat_indices]
    depth_pass = z_facing <= (min_z_for_points + z_eps)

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
    closed = -F.max_pool2d(-dilated, kernel_size=3, stride=1, padding=1)
    return closed[0, 0]

# ==========================================
# 2. Image Processing Module
# ==========================================

def prepare_image_targets(image_path, device, K, dist, grid_res=256):
    print(f"Loading image: {image_path}")
    img_bgr = cv2.imread(image_path)
    if img_bgr is None:
        raise FileNotFoundError(f"Failed to read {image_path}.")
        
    print("Applying Camera Calibration (Undistorting and cropping distortion borders)...")
    h, w = img_bgr.shape[:2]
    
    new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, (w, h), 1, (w, h))
    img_bgr = cv2.undistort(img_bgr, K, dist, None, new_K)
    
    x, y, w_roi, h_roi = roi
    if w_roi > 0 and h_roi > 0:
        img_bgr = img_bgr[y:y+h_roi, x:x+w_roi]
        new_K[0, 2] -= x
        new_K[1, 2] -= y
        
    input_rgb = cv2.cvtColor(img_bgr, cv2.COLOR_BGR2RGB)
    
    print("Extracting silhouette via rembg...")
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
# 2. 3D Mesh Processing Module
# ==========================================

def get_base_centroid(mesh, up_axis=2, percentile=2.0):
    verts = mesh.vertices
    thresh = np.percentile(verts[:, up_axis], percentile)
    base_verts = verts[verts[:, up_axis] <= thresh]
    c = np.mean(base_verts, axis=0)
    c[up_axis] = np.median(base_verts[:, up_axis])
    return c.astype(np.float32)

def load_and_normalize_meshes_locked(gt_path, recon_path, device, sample_count=80000):
    print("Loading meshes (Preserving Real-World Physical Scale and Pre-Alignment)...")
    gt_mesh = trimesh.load(gt_path)
    recon_mesh = trimesh.load(recon_path)

    up_axis = int(np.argmax(gt_mesh.extents))
    gt_base_c = get_base_centroid(gt_mesh, up_axis=up_axis)

    # 1. Deterministic geometry sorting for GT
    gt_mesh.process(validate=True)
    np.random.seed(42)
    random.seed(42)
    gt_pts_raw, face_indices = trimesh.sample.sample_surface(gt_mesh, sample_count, seed=42)
    gt_normals_raw = gt_mesh.face_normals[face_indices]

    gt_pts_raw = (gt_pts_raw - gt_base_c).astype(np.float32)
    if up_axis == 1: 
        gt_pts_raw = gt_pts_raw[:, [0, 2, 1]]
        gt_normals_raw = gt_normals_raw[:, [0, 2, 1]]
    elif up_axis == 0: 
        gt_pts_raw = gt_pts_raw[:, [1, 2, 0]]
        gt_normals_raw = gt_normals_raw[:, [1, 2, 0]]

    z_min_raw = gt_pts_raw[:, 2].min()
    gt_pts_raw[:, 2] -= z_min_raw

    gt_pts_gpu = torch.tensor(gt_pts_raw, device=device)
    gt_normals_gpu = torch.tensor(gt_normals_raw, device=device, dtype=torch.float32)
    z_max = gt_pts_gpu[:, 2].max().item()

    # 2. Deterministic geometry sorting for Recon
    recon_mesh.process(validate=True)
    np.random.seed(42)
    random.seed(42)
    recon_pts_raw, recon_face_idx = trimesh.sample.sample_surface(recon_mesh, 35000, seed=42)
    recon_normals_raw = recon_mesh.face_normals[recon_face_idx]
    
    recon_pts_raw = (recon_pts_raw - gt_base_c).astype(np.float32)
    if up_axis == 1: 
        recon_pts_raw = recon_pts_raw[:, [0, 2, 1]]
        recon_normals_raw = recon_normals_raw[:, [0, 2, 1]]
    elif up_axis == 0: 
        recon_pts_raw = recon_pts_raw[:, [1, 2, 0]]
        recon_normals_raw = recon_normals_raw[:, [1, 2, 0]]
        
    recon_pts_raw[:, 2] -= z_min_raw
    recon_pts_gpu = torch.tensor(recon_pts_raw, device=device)
    recon_normals_gpu = torch.tensor(recon_normals_raw, device=device, dtype=torch.float32)

    return {
        "gt_pts_gpu": gt_pts_gpu,
        "gt_normals_gpu": F.normalize(gt_normals_gpu, dim=-1),
        "recon_pts_gpu": recon_pts_gpu,
        "recon_normals_gpu": F.normalize(recon_normals_gpu, dim=-1),
        "z_max": z_max,
        "gt_base_c": gt_base_c,
    }

# ==========================================
# 3. Calibration-Seeded Raycast Optimizer
# ==========================================

def run_calibrated_optimization(gt_dict, img_dict, device, K, extrinsics_path, print_z, steps=150):
    print("Starting Calibration-Seeded Global Azimuth Sweep with Raycast Culling...")
    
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
    
    partition_mask = gt_dict['gt_pts_gpu'][:, 2] <= actual_print_z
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
            
            raycast_mask = point_cloud_raycast_culling(p_cam, n_cam, p_2d)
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
                
    print(f"Global 1D Sweep found starting Azimuth: {np.degrees(best_az_rad):.2f}° (IoU: {best_iou*100:.1f}%)")

    # --- Fine Sub-Pixel Optimization with Deterministic Lookup ---
    print("Sub-Pixel Raycast Refinement with Minor Tilt/Roll Absorption...")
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

        visible_mask = point_cloud_raycast_culling(p_cam, n_cam, proj_2d, z_eps=0.08)
        proj_2d_vis = proj_2d[visible_mask]

        if len(proj_2d_vis) < 50:
            proj_2d_vis = proj_2d

        d_contour = torch.cdist(proj_2d_vis, contour_2d_gpu, p=2)
        contour_pull_loss = d_contour.min(dim=0)[0].mean()

        # Deterministic Bilinear Interpolation (replaces non-deterministic CUDA grid_sampler_2d_backward)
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
    print(f"Final Sub-Pixel Opt -> Resolved Model Azimuth: {final_azim_deg:.2f}°")
    
    return {
        "est_h": est_h,
        "actual_print_z": actual_print_z,
        "delta_azim": delta_azim.detach(),
        "delta_pitch": delta_pitch.detach(),
        "delta_roll": delta_roll.detach(),
        "R_calib": R_calib,
        "C_w_current": C_w_current,
        "trans_2d": trans_2d.detach(),
        "intrinsics": intrinsics_tensor.detach()
    }

# ==========================================
# 4. Visualization Module
# ==========================================

def project_and_visualize(final_params, gt_dict, img_dict, device, output_path=None):
    print("Projecting Raycasted models and rendering solid visualization...")
    gt_pts_gpu = gt_dict['gt_pts_gpu']
    gt_normals_gpu = gt_dict['gt_normals_gpu']
    
    recon_pts_gpu = gt_dict['recon_pts_gpu']
    recon_normals_gpu = gt_dict['recon_normals_gpu']
    
    W, H, max_dim = img_dict['W'], img_dict['H'], img_dict['max_dim']
    bg_img = img_dict['rgb']

    partition_mask = gt_pts_gpu[:, 2] <= final_params['actual_print_z']
    active_pts = gt_pts_gpu[partition_mask].clone()
    active_normals = gt_normals_gpu[partition_mask].clone()
    
    recon_pts = recon_pts_gpu.clone()
    recon_normals = recon_normals_gpu.clone()

    with torch.no_grad():
        delta_azim = final_params['delta_azim']
        delta_pitch = final_params['delta_pitch']
        delta_roll = final_params['delta_roll']
        R_calib = final_params['R_calib']
        C_w_current = final_params['C_w_current']
        trans_2d = final_params['trans_2d']
        intrinsics = final_params['intrinsics']
        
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
        R_correction = R_roll @ R_pitch

        def apply_raycast_projection(pts, normals):
            pts_rot = pts @ (R_correction @ R_z_obj).T
            n_rot = normals @ (R_correction @ R_z_obj).T
            
            p_cam = (pts_rot - C_w_current) @ R_calib.T
            n_cam = n_rot @ R_calib.T
            
            z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
            px = intrinsics[0] * (p_cam[:, 0:1] / z_depth) + intrinsics[2]
            py = intrinsics[1] * (p_cam[:, 1:2] / z_depth) + intrinsics[3]
            proj_norm = torch.cat([px, py], dim=-1) + trans_2d
            
            visible_mask = point_cloud_raycast_culling(p_cam, n_cam, proj_norm, z_eps=0.08)
            
            px_out = proj_norm[visible_mask, 0] * (max_dim * 0.5) + (W * 0.5)
            py_out = proj_norm[visible_mask, 1] * (max_dim * 0.5) + (H * 0.5)
            return px_out.cpu().numpy(), py_out.cpu().numpy()
        
        px_gt, py_gt = apply_raycast_projection(active_pts, active_normals)
        px_recon, py_recon = apply_raycast_projection(recon_pts, recon_normals)

    fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(18, 7))

    ax1.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax1.set_xlim(0, W); ax1.set_ylim(H, 0)
    ax1.set_title("Raw Undistorted 2D Image", fontsize=14, pad=15)
    
    ax2.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax2.scatter(px_gt, py_gt, s=0.075, c='dodgerblue', alpha=0.8, label='Ground Truth Partition')
    ax2.set_xlim(0, W); ax2.set_ylim(H, 0)
    ax2.set_title("Raycasted GT Projection", fontsize=14, pad=30)
    ax2.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize='medium', framealpha=0.9)

    ax3.imshow(bg_img, extent=[0, W, H, 0], interpolation='nearest')
    ax3.scatter(px_gt, py_gt, s=0.075, c='dodgerblue', alpha=0.4, label='Ground Truth Partition')
    ax3.scatter(px_recon, py_recon, s=0.075, c='red', alpha=0.6, label='Reconstruction')
    ax3.set_xlim(0, W); ax3.set_ylim(H, 0)
    ax3.set_title("Solid GT + Recon Overlay", fontsize=14, pad=35)
    ax3.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize='medium', framealpha=0.9)

    for ax in [ax1, ax2, ax3]:
        ax.set_frame_on(False)
        ax.get_xaxis().set_visible(False)
        ax.get_yaxis().set_visible(False)
        for spine in ax.spines.values():
            spine.set_visible(False)

    plt.subplots_adjust(left=0.03, right=0.97, top=0.82, bottom=0.02, wspace=0.1)

    if output_path:
        plt.savefig(output_path, dpi=150, bbox_inches='tight')
        print(f"Saved instantaneous visualization to {output_path}")
    
    plt.close()

# ==========================================
# 5. Main Orchestrator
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

    parser = argparse.ArgumentParser(description="Deterministic Raycast-Seeded 3D-to-2D Pose Alignment")
    parser.add_argument("--img", type=str, required=True, help="Target 2D image")
    parser.add_argument("--gt", type=str, required=True, help="Aligned GT mesh (Full STL)")
    parser.add_argument("--recon", type=str, required=True, help="Aligned Recon mesh (Partial STL)")
    parser.add_argument("--k_matrix", type=str, required=True, help="Path to camera_matrix.npy")
    parser.add_argument("--dist_coeff", type=str, required=True, help="Path to dist_coeffs.npy")
    parser.add_argument("--extrinsics", type=str, required=True, help="Path to checkerboard extrinsics.npz")
    parser.add_argument("--print_z", type=float, default=None, help="Exact calculated Z-travel based on layer height")
    parser.add_argument("--output", type=str, default=None, help="Save path for visualization plot")
    args = parser.parse_args()

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"Pipeline Initialization | Device: {device}")

    def load_calib_array(path):
        if not os.path.exists(path): raise FileNotFoundError(f"Missing {path}")
        return np.load(path) if path.endswith('.npy') else np.loadtxt(path)

    K = load_calib_array(args.k_matrix).astype(np.float32)
    dist = load_calib_array(args.dist_coeff).astype(np.float32)

    img_dict = prepare_image_targets(args.img, device, K, dist)
    gt_dict = load_and_normalize_meshes_locked(args.gt, args.recon, device)
    
    final_params = run_calibrated_optimization(gt_dict, img_dict, device, img_dict['new_K'], args.extrinsics, args.print_z)
    
    project_and_visualize(final_params, gt_dict, img_dict, device, output_path=args.output)

if __name__ == "__main__":
    main()