import argparse
from datetime import datetime
import os
import random
import cv2
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
from mpl_toolkits.axes_grid1 import make_axes_locatable
import numpy as np
import pandas as pd
import scipy.ndimage as ndimage
from rembg import new_session, remove
import torch
import torch.nn.functional as F
import trimesh
import open3d as o3d

# ==========================================
# 1. Camera Math & Raycasting Module
# ==========================================


def get_normalized_intrinsics(K, W, H, max_dim, device):
  fx = K[0, 0] / (max_dim * 0.5)
  fy = K[1, 1] / (max_dim * 0.5)
  cx = (K[0, 2] - W * 0.5) / (max_dim * 0.5)
  cy = (K[1, 2] - H * 0.5) / (max_dim * 0.5)
  return torch.tensor([fx, fy, cx, cy], dtype=torch.float32, device=device)


def point_cloud_raycast_culling(
    p_cam, n_cam, p_2d, grid_res=1024, z_eps=0.15
):
  ray_dirs = p_cam / (torch.norm(p_cam, dim=-1, keepdim=True) + 1e-8)
  facing_camera = (ray_dirs * n_cam).sum(dim=-1) < 0.15
  if not facing_camera.any():
    return facing_camera

  p_2d_facing = p_2d[facing_camera]
  z_facing = p_cam[facing_camera, 2]
  p_min, p_max = p_2d.min(dim=0)[0], p_2d.max(dim=0)[0]
  p_span = p_max - p_min + 1e-5

  u = torch.clamp(
      ((p_2d_facing[:, 0] - p_min[0]) / p_span[0] * (grid_res - 1)).long(),
      0,
      grid_res - 1,
  )
  v = torch.clamp(
      ((p_2d_facing[:, 1] - p_min[1]) / p_span[1] * (grid_res - 1)).long(),
      0,
      grid_res - 1,
  )
  flat_indices = v * grid_res + u

  sort_idx = torch.argsort(z_facing, descending=True)
  sorted_flat_indices = flat_indices[sort_idx]
  z_buffer = torch.full(
      (grid_res * grid_res,), float("inf"), device=p_cam.device
  )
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

  canvas = torch.zeros(
      (grid_res * grid_res,), dtype=torch.float32, device=proj_2d.device
  )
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
  _, target_mask = cv2.threshold(
      remove(input_rgb, session=session)[:, :, 3], 127, 255, cv2.THRESH_BINARY
  )
  H, W = target_mask.shape
  max_dim = float(max(H, W))

  y_idx, x_idx = np.where(target_mask > 0)
  target_2d = np.stack(
      [(x_idx - W * 0.5) / (max_dim * 0.5), (y_idx - H * 0.5) / (max_dim * 0.5)],
      axis=-1,
  )

  contours, _ = cv2.findContours(
      target_mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE
  )
  largest_contour = max(contours, key=cv2.contourArea).reshape(-1, 2)
  contour_2d = np.stack(
      [
          (largest_contour[:, 0] - W * 0.5) / (max_dim * 0.5),
          (largest_contour[:, 1] - H * 0.5) / (max_dim * 0.5),
      ],
      axis=-1,
  )

  dist_out = cv2.GaussianBlur(
      cv2.distanceTransform(255 - target_mask, cv2.DIST_L2, 5)
      / (max_dim * 0.5),
      (5, 5),
      0,
  )

  grid_y, grid_x = torch.meshgrid(
      torch.linspace(-1.0, 1.0, 256, device=device) * (max_dim / H),
      torch.linspace(-1.0, 1.0, 256, device=device) * (max_dim / W),
      indexing="ij",
  )
  mask_tensor = torch.tensor(
      target_mask > 127, dtype=torch.float32, device=device
  )[None, None, :, :]
  target_grid_sharp = (
      F.grid_sample(
          mask_tensor,
          torch.stack([grid_x, grid_y], dim=-1)[None, :, :, :],
          mode="bilinear",
          align_corners=False,
          padding_mode="zeros",
      )[0, 0]
      > 0.5
  ).float()

  return {
      "rgb": input_rgb,
      "W": W,
      "H": H,
      "max_dim": max_dim,
      "new_K": new_K,
      "target_2d_gpu": torch.tensor(
          target_2d, dtype=torch.float32, device=device
      ),
      "contour_2d_gpu": torch.tensor(
          contour_2d, dtype=torch.float32, device=device
      ),
      "dist_out_gpu": torch.tensor(
          dist_out, dtype=torch.float32, device=device
      ),
      "target_grid_sharp": target_grid_sharp,
  }


# ==========================================
# 3. 3D Mesh Processing & Slicing
# ==========================================


def get_base_centroid(mesh, up_axis=2, percentile=2.0):
  verts = mesh.vertices
  thresh = np.percentile(verts[:, up_axis], percentile)
  base_verts = verts[verts[:, up_axis] <= thresh]
  c = np.mean(base_verts, axis=0)
  c[up_axis] = np.median(base_verts[:, up_axis])
  return c


def compute_mesh_to_mesh_iou(gt_mesh, recon_mesh, print_z, resolution=64):
  try:
    if print_z is not None and print_z < gt_mesh.vertices[:, 2].max():
      try:
        gt_sliced = gt_mesh.slice_plane(
            plane_origin=[0, 0, print_z], plane_normal=[0, 0, -1], cap=True
        )
      except Exception:
        gt_sliced = gt_mesh.slice_plane(
            plane_origin=[0, 0, print_z], plane_normal=[0, 0, -1]
        )
      if gt_sliced is None or len(gt_sliced.vertices) == 0:
        gt_sliced = gt_mesh
    else:
      gt_sliced = gt_mesh

    bounds = np.vstack([gt_sliced.bounds, recon_mesh.bounds])
    min_b, max_b = bounds.min(axis=0), bounds.max(axis=0)
    span = max_b - min_b
    pitch = float(max(span) / resolution)
    if pitch <= 1e-6:
      return 0.0

    gt_vox = gt_sliced.voxelized(pitch=pitch)
    recon_vox = recon_mesh.voxelized(pitch=pitch)

    def get_vox_translation(vox, mesh):
      if hasattr(vox, "translation") and vox.translation is not None:
        return np.asarray(vox.translation, dtype=float)
      elif hasattr(vox, "transform") and vox.transform is not None:
        return np.asarray(vox.transform[:3, 3], dtype=float)
      return np.asarray(mesh.bounds[0], dtype=float)

    gt_trans = get_vox_translation(gt_vox, gt_sliced)
    recon_trans = get_vox_translation(recon_vox, recon_mesh)

    grid_dim = np.ceil(span / pitch).astype(int) + 4
    gt_p = np.zeros(grid_dim, dtype=bool)
    recon_p = np.zeros(grid_dim, dtype=bool)

    gt_offset = np.round((gt_trans - min_b) / pitch).astype(int)
    recon_offset = np.round((recon_trans - min_b) / pitch).astype(int)

    def blit_to_canvas(canvas, vox_matrix, offset):
      gx, gy, gz = vox_matrix.shape
      sx, sy, sz = np.maximum(offset, 0)
      ex, ey, ez = np.minimum(offset + np.array([gx, gy, gz]), canvas.shape)

      vx_s = max(0, -offset[0])
      vy_s = max(0, -offset[1])
      vz_s = max(0, -offset[2])

      vx_e = vx_s + (ex - sx)
      vy_e = vy_s + (ey - sy)
      vz_e = vz_s + (ez - sz)

      if ex > sx and ey > sy and ez > sz:
        canvas[sx:ex, sy:ey, sz:ez] = vox_matrix[vx_s:vx_e, vy_s:vy_e, vz_s:vz_e]

    blit_to_canvas(gt_p, gt_vox.matrix, gt_offset)
    blit_to_canvas(recon_p, recon_vox.matrix, recon_offset)

    gt_p_solid = ndimage.binary_fill_holes(gt_p)
    recon_p_solid = ndimage.binary_fill_holes(recon_p)

    intersection = np.logical_and(gt_p_solid, recon_p_solid).sum()
    union = np.logical_or(gt_p_solid, recon_p_solid).sum()
    return float(intersection / union) if union > 0 else 0.0
  except Exception as e:
    print(f"Warning: Volumetric IoU failed - {e}")
    return 0.0


def load_and_normalize_meshes_locked(
    gt_path, recon_path, device, pts_per_sq_mm=3.0, quiet=False
):
  if not quiet:
    print("Loading meshes and computing adaptive surface sampling...")
  gt_mesh = trimesh.load(gt_path)
  recon_mesh = trimesh.load(recon_path)

  up_axis = int(np.argmax(gt_mesh.extents))
  gt_base_c = get_base_centroid(gt_mesh, up_axis=up_axis)

  T_center = trimesh.transformations.translation_matrix(-gt_base_c)
  gt_mesh.apply_transform(T_center)
  recon_mesh.apply_transform(T_center)

  if up_axis == 1:
    T_swap = np.array(
        [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]
    )
    gt_mesh.apply_transform(T_swap)
    recon_mesh.apply_transform(T_swap)
  elif up_axis == 0:
    T_swap = np.array(
        [[0, 0, 1, 0], [0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1]]
    )
    gt_mesh.apply_transform(T_swap)
    recon_mesh.apply_transform(T_swap)

  z_min = gt_mesh.vertices[:, 2].min()
  T_floor = trimesh.transformations.translation_matrix([0, 0, -z_min])
  gt_mesh.apply_transform(T_floor)
  recon_mesh.apply_transform(T_floor)

  gt_sample_count = max(20000, min(int(gt_mesh.area * pts_per_sq_mm), 50000))
  recon_sample_count = max(
      20000, min(int(recon_mesh.area * pts_per_sq_mm), 50000)
  )

  if os.path.abspath(gt_path) == os.path.abspath(recon_path):
    gt_pts_raw, gt_normals_raw = (
        gt_mesh.vertices.copy(),
        gt_mesh.vertex_normals.copy(),
    )
    recon_pts_raw, recon_normals_raw = (
        recon_mesh.vertices.copy(),
        recon_mesh.vertex_normals.copy(),
    )
  else:
    np.random.seed(42)
    random.seed(42)
    gt_pts_raw, gt_face_idx = trimesh.sample.sample_surface(
        gt_mesh, gt_sample_count, seed=42
    )
    gt_normals_raw = gt_mesh.face_normals[gt_face_idx]
    recon_pts_raw, recon_face_idx = trimesh.sample.sample_surface(
        recon_mesh, recon_sample_count, seed=42
    )
    recon_normals_raw = recon_mesh.face_normals[recon_face_idx]

  return {
      "gt_pts_gpu": torch.tensor(
          gt_pts_raw, dtype=torch.float32, device=device
      ),
      "gt_normals_gpu": F.normalize(
          torch.tensor(gt_normals_raw, device=device, dtype=torch.float32),
          dim=-1,
      ),
      "recon_pts_gpu": torch.tensor(
          recon_pts_raw, dtype=torch.float32, device=device
      ),
      "recon_normals_gpu": F.normalize(
          torch.tensor(recon_normals_raw, device=device, dtype=torch.float32),
          dim=-1,
      ),
      "z_max": gt_mesh.vertices[:, 2].max(),
      "gt_mesh": gt_mesh,
      "recon_mesh": recon_mesh,
  }


# ==========================================
# 4. Calibration-Seeded Raycast Optimizer
# ==========================================


def run_calibrated_optimization(
    gt_dict,
    img_dict,
    device,
    K,
    extrinsics_path,
    print_z,
    steps=150,
    quiet=False,
):
  if not quiet:
    print("Starting Global Azimuth Sweep...")
  calib = np.load(extrinsics_path)
  R_calib = torch.tensor(calib["R"], device=device, dtype=torch.float32)
  C_w_calib = -R_calib.T @ torch.tensor(
      calib["tvec"].flatten(), device=device, dtype=torch.float32
  )

  actual_print_z = float(print_z) if print_z is not None else gt_dict["z_max"]
  C_w_current = C_w_calib.clone()
  C_w_current[2] += actual_print_z

  target_2d_gpu, target_grid_sharp, contour_2d_gpu, dist_out_gpu = (
      img_dict["target_2d_gpu"],
      img_dict["target_grid_sharp"],
      img_dict["contour_2d_gpu"],
      img_dict["dist_out_gpu"],
  )
  W, H, max_dim = img_dict["W"], img_dict["H"], img_dict["max_dim"]
  intrinsics_tensor = get_normalized_intrinsics(K, W, H, max_dim, device)

  mask_min, mask_max = target_2d_gpu.min(dim=0)[0], target_2d_gpu.max(dim=0)[0]
  mask_center = (mask_min + mask_max) * 0.5

  partition_mask = gt_dict["gt_pts_gpu"][:, 2] <= actual_print_z
  active_pts = gt_dict["gt_pts_gpu"][partition_mask].clone()
  active_normals = gt_dict["gt_normals_gpu"][partition_mask].clone()

  best_iou, best_az_rad = -1.0, 0.0

  with torch.no_grad():
    for test_az_deg in np.linspace(0.0, 359.0, 360):
      cos_d, sin_d = np.cos(np.radians(test_az_deg)), np.sin(
          np.radians(test_az_deg)
      )
      R_z_obj = torch.tensor(
          [[cos_d, -sin_d, 0.0], [sin_d, cos_d, 0.0], [0.0, 0.0, 1.0]],
          device=device,
          dtype=torch.float32,
      )

      p_cam = ((active_pts @ R_z_obj.T) - C_w_current) @ R_calib.T
      n_cam = (active_normals @ R_z_obj.T) @ R_calib.T
      if not (p_cam[:, 2] > 1.0).any():
        continue

      z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
      p_2d = torch.cat(
          [
              intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth)
              + intrinsics_tensor[2],
              intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth)
              + intrinsics_tensor[3],
          ],
          dim=-1,
      )

      valid_mask = (p_cam[:, 2] > 1.0) & point_cloud_raycast_culling(
          p_cam, n_cam, p_2d, grid_res=1024, z_eps=0.15
      )
      p_2d_vis = p_2d[valid_mask]
      if len(p_2d_vis) < 100:
        continue

      p_min, p_max = p_2d_vis.min(dim=0)[0], p_2d_vis.max(dim=0)[0]
      tr = torch.tensor(
          [
              mask_center[0] - ((p_min[0] + p_max[0]) * 0.5),
              mask_max[1] - p_max[1],
          ],
          device=device,
          dtype=torch.float32,
      )

      valid_p_2d = (p_2d_vis + tr)[(p_2d_vis + tr)[:, 1] >= (mask_min[1] - 0.01)]
      if len(valid_p_2d) < 100:
        continue

      pred_mask = rasterize_sharp_mask(valid_p_2d)
      inter = (pred_mask * target_grid_sharp).sum()
      union = (
          pred_mask + target_grid_sharp - pred_mask * target_grid_sharp
      ).sum() + 1e-6
      iou = (inter / union).item()

      if iou > best_iou:
        best_iou, best_az_rad = iou, np.radians(test_az_deg)

  if not quiet:
    print("Sub-Pixel Raycast Refinement...")
  delta_azim = torch.tensor(
      best_az_rad, device=device, dtype=torch.float32, requires_grad=True
  )
  delta_pitch, delta_roll = (
      torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True),
      torch.tensor(0.0, device=device, dtype=torch.float32, requires_grad=True),
  )

  with torch.no_grad():
    cos_d, sin_d = np.cos(best_az_rad), np.sin(best_az_rad)
    R_z_obj = torch.tensor(
        [[cos_d, -sin_d, 0.0], [sin_d, cos_d, 0.0], [0.0, 0.0, 1.0]],
        device=device,
        dtype=torch.float32,
    )
    p_cam0 = ((active_pts @ R_z_obj.T) - C_w_current) @ R_calib.T
    z_depth = torch.clamp(p_cam0[:, 2:3], min=1.0)
    p0 = torch.cat(
        [
            intrinsics_tensor[0] * (p_cam0[:, 0:1] / z_depth)
            + intrinsics_tensor[2],
            intrinsics_tensor[1] * (p_cam0[:, 1:2] / z_depth)
            + intrinsics_tensor[3],
        ],
        dim=-1,
    )
    p0_min, p0_max = p0.min(dim=0)[0], p0.max(dim=0)[0]
    init_trans = torch.tensor(
        [
            mask_center[0] - ((p0_min[0] + p0_max[0]) * 0.5),
            mask_max[1] - p0_max[1],
        ],
        device=device,
        dtype=torch.float32,
    )

  trans_2d = init_trans.clone().detach().requires_grad_(True)
  optimizer = torch.optim.Adam([
      {"params": [delta_azim], "lr": 0.01},
      {"params": [delta_pitch, delta_roll], "lr": 0.001},
      {"params": [trans_2d], "lr": 0.01},
  ])
  scheduler = torch.optim.lr_scheduler.CosineAnnealingLR(
      optimizer, T_max=steps, eta_min=1e-5
  )
  pts_opt_sub, n_opt_sub, target_opt_sub = (
      active_pts[::15],
      active_normals[::15],
      target_2d_gpu[::20],
  )

  for step in range(steps):
    optimizer.zero_grad()
    cos_d, sin_d, zero, one = (
        torch.cos(delta_azim),
        torch.sin(delta_azim),
        torch.tensor(0.0, device=device),
        torch.tensor(1.0, device=device),
    )
    R_z_obj = torch.stack([
        torch.stack([cos_d, -sin_d, zero]),
        torch.stack([sin_d, cos_d, zero]),
        torch.stack([zero, zero, one]),
    ])
    cp, sp, cr, sr = (
        torch.cos(delta_pitch),
        torch.sin(delta_pitch),
        torch.cos(delta_roll),
        torch.sin(delta_roll),
    )
    R_pitch = torch.stack([
        torch.stack([one, zero, zero]),
        torch.stack([zero, cp, -sp]),
        torch.stack([zero, sp, cp]),
    ])
    R_roll = torch.stack([
        torch.stack([cr, -sr, zero]),
        torch.stack([sr, cr, zero]),
        torch.stack([zero, zero, one]),
    ])

    p_cam = ((pts_opt_sub @ (R_roll @ R_pitch @ R_z_obj).T) - C_w_current) @ R_calib.T
    n_cam = (n_opt_sub @ (R_roll @ R_pitch @ R_z_obj).T) @ R_calib.T
    z_depth = torch.clamp(p_cam[:, 2:3], min=0.5)
    proj_2d = (
        torch.cat(
            [
                intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth)
                + intrinsics_tensor[2],
                intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth)
                + intrinsics_tensor[3],
            ],
            dim=-1,
        )
        + trans_2d
    )
    proj_2d_vis = proj_2d[
        point_cloud_raycast_culling(
            p_cam, n_cam, proj_2d, grid_res=1024, z_eps=0.15
        )
    ]
    if len(proj_2d_vis) < 50:
      proj_2d_vis = proj_2d

    d_contour = torch.cdist(proj_2d_vis, contour_2d_gpu, p=2)
    gx_norm, gy_norm = (
        proj_2d_vis[:, 0] * (max_dim / W),
        proj_2d_vis[:, 1] * (max_dim / H),
    )
    x_pix, y_pix = (gx_norm + 1.0) * 0.5 * (W - 1), (gy_norm + 1.0) * 0.5 * (
        H - 1
    )
    x0, y0 = torch.clamp(torch.floor(x_pix).long(), 0, W - 1), torch.clamp(
        torch.floor(y_pix).long(), 0, H - 1
    )
    x1, y1 = torch.clamp(x0 + 1, 0, W - 1), torch.clamp(y0 + 1, 0, H - 1)

    wa, wb, wc, wd = (
        (x1.float() - x_pix) * (y1.float() - y_pix),
        (x1.float() - x_pix) * (y_pix - y0.float()),
        (x_pix - x0.float()) * (y1.float() - y_pix),
        (x_pix - x0.float()) * (y_pix - y0.float()),
    )
    outside_loss = (
        wa * dist_out_gpu[y0, x0]
        + wb * dist_out_gpu[y1, x0]
        + wc * dist_out_gpu[y0, x1]
        + wd * dist_out_gpu[y1, x1]
    ).mean()
    d_interior = torch.cdist(proj_2d_vis, target_opt_sub, p=2)

    loss = (
        2.0 * d_contour.min(dim=0)[0].mean()
        + 1.5 * outside_loss
        + 0.2
        * (
            d_interior.min(dim=0)[0].mean()
            + 0.5 * d_interior.min(dim=1)[0].mean()
        )
        + 2.0 * (delta_pitch**2 + delta_roll**2)
    )
    loss.backward()
    optimizer.step()
    scheduler.step()

  final_R = (R_roll @ R_pitch @ R_z_obj).T
  with torch.no_grad():
    p_cam = ((active_pts @ final_R) - C_w_current) @ R_calib.T
    z_depth = torch.clamp(p_cam[:, 2:3], min=1.0)
    proj_2d = (
        torch.cat(
            [
                intrinsics_tensor[0] * (p_cam[:, 0:1] / z_depth)
                + intrinsics_tensor[2],
                intrinsics_tensor[1] * (p_cam[:, 1:2] / z_depth)
                + intrinsics_tensor[3],
            ],
            dim=-1,
        )
        + trans_2d.detach()
    )
    pred_mask = rasterize_sharp_mask(proj_2d)
    inter = (pred_mask * target_grid_sharp).sum()
    union = (
        pred_mask + target_grid_sharp - pred_mask * target_grid_sharp
    ).sum() + 1e-6
    final_iou_image = (inter / union).item()

  return {
      "actual_print_z": actual_print_z,
      "delta_azim": delta_azim.detach(),
      "delta_pitch": delta_pitch.detach(),
      "delta_roll": delta_roll.detach(),
      "R_calib": R_calib,
      "C_w_current": C_w_current,
      "trans_2d": trans_2d.detach(),
      "intrinsics": intrinsics_tensor.detach(),
      "final_iou_image": final_iou_image,
  }


# ==========================================
# 5. Validation & Multi-Pane Visualizer
# ==========================================


def chunked_cdist_nearest(pts1, pts2, chunk_size=5000):
  N = pts1.shape[0]
  nearest_idx = torch.zeros(N, dtype=torch.long, device=pts1.device)
  min_dists = torch.full((N,), float("inf"), device=pts1.device)
  for i in range(0, N, chunk_size):
    end = min(i + chunk_size, N)
    dist_mat = torch.cdist(pts1[i:end], pts2)
    min_val, min_idx = torch.min(dist_mat, dim=1)
    min_dists[i:end] = min_val
    nearest_idx[i:end] = min_idx
  return min_dists, nearest_idx


def compute_visible_surface_error(
    final_params,
    gt_dict,
    img_dict,
    device,
    dist_threshold_mm=3.0,
    missing_threshold_mm=8.0,
    quiet=False,
):
  if not quiet:
    print("\nExecuting Validation & Partitioned Mesh-to-Mesh IoU...")

  delta_azim, delta_pitch, delta_roll = (
      final_params["delta_azim"],
      final_params["delta_pitch"],
      final_params["delta_roll"],
  )
  R_calib, C_w_current, intrinsics = (
      final_params["R_calib"],
      final_params["C_w_current"],
      final_params["intrinsics"],
  )

  cos_d, sin_d, zero, one = (
      torch.cos(delta_azim),
      torch.sin(delta_azim),
      torch.tensor(0.0, device=device),
      torch.tensor(1.0, device=device),
  )
  R_z_obj = torch.stack([
      torch.stack([cos_d, -sin_d, zero]),
      torch.stack([sin_d, cos_d, zero]),
      torch.stack([zero, zero, one]),
  ])
  cp, sp, cr, sr = (
      torch.cos(delta_pitch),
      torch.sin(delta_pitch),
      torch.cos(delta_roll),
      torch.sin(delta_roll),
  )
  R_pitch = torch.stack([
      torch.stack([one, zero, zero]),
      torch.stack([zero, cp, -sp]),
      torch.stack([zero, sp, cp]),
  ])
  R_roll = torch.stack([
      torch.stack([cr, -sr, zero]),
      torch.stack([sr, cr, zero]),
      torch.stack([zero, zero, one]),
  ])
  R_total = (R_roll @ R_pitch @ R_z_obj).T

  partition_mask = (
      gt_dict["gt_pts_gpu"][:, 2] <= final_params["actual_print_z"]
  )
  gt_pts, gt_normals = (
      gt_dict["gt_pts_gpu"][partition_mask],
      gt_dict["gt_normals_gpu"][partition_mask],
  )
  gt_cam = (gt_pts @ R_total - C_w_current) @ R_calib.T
  gt_n_cam = (gt_normals @ R_total) @ R_calib.T

  z_depth_gt = torch.clamp(gt_cam[:, 2:3], min=1e-3)
  px_gt = intrinsics[0] * (gt_cam[:, 0:1] / z_depth_gt) + intrinsics[2]
  py_gt = intrinsics[1] * (gt_cam[:, 1:2] / z_depth_gt) + intrinsics[3]

  vis_mask_gt = point_cloud_raycast_culling(
      gt_cam, gt_n_cam, torch.cat([px_gt, py_gt], dim=-1), grid_res=1024, z_eps=0.15
  )
  gt_vis_pts, gt_vis_normals = gt_pts[vis_mask_gt], gt_normals[vis_mask_gt]

  recon_pts, recon_normals = (
      gt_dict["recon_pts_gpu"],
      gt_dict["recon_normals_gpu"],
  )
  recon_cam = (recon_pts @ R_total - C_w_current) @ R_calib.T
  recon_n_cam = (recon_normals @ R_total) @ R_calib.T

  z_depth_rec = torch.clamp(recon_cam[:, 2:3], min=1e-3)
  px_rec = intrinsics[0] * (recon_cam[:, 0:1] / z_depth_rec) + intrinsics[2]
  py_rec = intrinsics[1] * (recon_cam[:, 1:2] / z_depth_rec) + intrinsics[3]

  vis_mask_rec = point_cloud_raycast_culling(
      recon_cam, recon_n_cam, torch.cat([px_rec, py_rec], dim=-1), grid_res=1024, z_eps=0.15
  )
  recon_vis_pts = recon_pts[vis_mask_rec]

  if len(gt_vis_pts) == 0 or len(recon_vis_pts) == 0:
    return None

    '''
  # Statistical Outlier Removal (SOR) to prevent floating artifacts from skewing errors
  if len(recon_vis_pts) > 50:
    pcd = o3d.geometry.PointCloud()
    pcd.points = o3d.utility.Vector3dVector(recon_vis_pts.cpu().numpy())
    cl, ind = pcd.remove_statistical_outlier(nb_neighbors=20, std_ratio=2.0)
    recon_vis_pts = recon_vis_pts[ind]'''

  min_dists_gt2rec, nearest_rec_idx = chunked_cdist_nearest(
      gt_vis_pts, recon_vis_pts
  )
  signed_p2p_dist_mm = (
      (recon_vis_pts[nearest_rec_idx] - gt_vis_pts) * gt_vis_normals
  ).sum(dim=-1)
  signed_p2p_microns = signed_p2p_dist_mm * 1000.0

  # Point state classification
  dist_recon_mm = min_dists_gt2rec.cpu().numpy()
  
  # Remove extreme mask category; route everything into continuous colormap up to missing threshold
  valid_gt_mask = dist_recon_mm < missing_threshold_mm
  extreme_mask = np.zeros_like(valid_gt_mask, dtype=bool) 
  missing_mask = dist_recon_mm >= missing_threshold_mm

  valid_signed_microns = signed_p2p_microns[valid_gt_mask]

  if len(valid_signed_microns) > 0:
    abs_errors = torch.abs(valid_signed_microns)
    mae, surface_dft = (
        abs_errors.mean().item(),
        valid_signed_microns.mean().item(),
    )
    bbox_diag_mm = (
        torch.norm(gt_pts.max(dim=0)[0] - gt_pts.min(dim=0)[0]).item()
    )
    mse_mm = ((abs_errors / 1000.0) ** 2).mean().item()
    psnr = 10 * np.log10((bbox_diag_mm**2) / mse_mm) if mse_mm > 0 else 100.0

    z_gt, z_rec = gt_vis_pts[:, 2], recon_vis_pts[nearest_rec_idx, 2]
    mu_x, mu_y, var_x, var_y = (
        z_gt.mean().item(),
        z_rec.mean().item(),
        z_gt.var().item(),
        z_rec.var().item(),
    )
    cov_xy = torch.mean((z_gt - mu_x) * (z_rec - mu_y)).item()
    c1, c2 = (0.01 * bbox_diag_mm) ** 2, (0.03 * bbox_diag_mm) ** 2
    ssim = ((2 * mu_x * mu_y + c1) * (2 * cov_xy + c2)) / (
        (mu_x**2 + mu_y**2 + c1) * (var_x + var_y + c2)
    )
  else:
    mae, surface_dft, psnr, ssim = 0, 0, 0, 0

  mesh_to_mesh_iou = compute_mesh_to_mesh_iou(
      gt_dict["gt_mesh"],
      gt_dict["recon_mesh"],
      print_z=final_params["actual_print_z"],
  )

  W, H, max_dim, trans_2d = (
      img_dict["W"],
      img_dict["H"],
      img_dict["max_dim"],
      final_params["trans_2d"].detach(),
  )
  px_gt_denorm, py_gt_denorm = (
      px_gt[vis_mask_gt] * (max_dim * 0.5) + (W * 0.5),
      py_gt[vis_mask_gt] * (max_dim * 0.5) + (H * 0.5),
  )
  px_recon_denorm, py_recon_denorm = (
      px_rec[vis_mask_rec] + trans_2d[0]
  ) * (max_dim * 0.5) + (W * 0.5), (
      py_rec[vis_mask_rec] + trans_2d[1]
  ) * (max_dim * 0.5) + (H * 0.5)

  return {
      "px_gt": px_gt_denorm.cpu().numpy(),
      "py_gt": py_gt_denorm.cpu().numpy(),
      "px_recon": px_recon_denorm.cpu().numpy(),
      "py_recon": py_recon_denorm.cpu().numpy(),
      "errors_microns": signed_p2p_microns.cpu().numpy(),
      "valid_mask": valid_gt_mask,
      "extreme_mask": extreme_mask,
      "missing_mask": missing_mask,
      "metrics": {
          "mae": mae,
          "surface_dft": surface_dft,
          "psnr": psnr,
          "ssim": ssim,
          "iou_image": final_params["final_iou_image"],
          "iou_mesh": mesh_to_mesh_iou,
      },
  }


def project_and_visualize_combined(
    validation_results, img_dict, output_path=None, quiet=False
):
  if validation_results is None:
    return
  if not quiet:
    print("Projecting Raycasted models and rendering Visualizers...")
  W, H, bg_img = img_dict["W"], img_dict["H"], img_dict["rgb"]

  px_gt, py_gt, px_recon, py_recon = (
      validation_results["px_gt"], validation_results["py_gt"],
      validation_results["px_recon"], validation_results["py_recon"],
  )
  valid_mask, missing_mask = (
      validation_results["valid_mask"], validation_results["missing_mask"],
  )
  valid_px, valid_py = px_gt[valid_mask], py_gt[valid_mask]
  valid_errors = validation_results["errors_microns"][valid_mask]
  custom_error_cmap = LinearSegmentedColormap.from_list("blue_green_red", ["#08519c", "#41b6c4", "#74C476", "#fdae6b", "#de2d26"], N=256)

  # ==========================================
  # Subplot 1: Viewers (3 Panes)
  # ==========================================
  fig1, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(18, 7))

  ax1.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax1.set_xlim(0, W); ax1.set_ylim(H, 0); ax1.set_title("Raw Undistorted 2D Image", fontsize=14, pad=15)

  ax2.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax2.scatter(px_gt, py_gt, s=0.075, c="dodgerblue", alpha=0.8, label="Ground Truth Partition")
  ax2.set_xlim(0, W); ax2.set_ylim(H, 0); ax2.set_title("Raycasted GT Projection", fontsize=14, pad=30)
  ax2.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize="large", framealpha=0.9)

  ax3.imshow(bg_img, extent=[0, W, H, 0], interpolation="nearest")
  ax3.scatter(px_gt, py_gt, s=0.075, c="dodgerblue", alpha=0.4, label="Ground Truth")
  ax3.scatter(px_recon, py_recon, s=0.075, c="red", alpha=0.6, label="Reconstruction")
  ax3.set_xlim(0, W); ax3.set_ylim(H, 0); ax3.set_title("Solid GT + Recon Overlay", fontsize=14, pad=35)
  ax3.legend(markerscale=15, loc="upper center", bbox_to_anchor=(0.5, 1.0), fontsize="large", framealpha=0.9)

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

  # ==========================================
  # Subplot 2: Scoring Metric (1 Pane)
  # ==========================================
  fig2, ax4 = plt.subplots(figsize=(8, 7))
  
  # Calculate bounding box to crop empty background space
  pad = 50
  x_min, x_max = px_gt.min() - pad, px_gt.max() + pad
  y_min, y_max = py_gt.min() - pad, py_gt.max() + pad
  
  ax4.scatter(px_gt, py_gt, c="#e2e8f0", s=1.0, alpha=0.3)
  
  if missing_mask.any():
    ax4.scatter(px_gt[missing_mask], py_gt[missing_mask], c="#334155", s=1.0, alpha=0.9, label="Missing Surface (>8mm)")

  # Absolute maximum threshold instead of percentile clamping
  vmax_val = 8000.0
  
  # Explicit scatter renderer to eliminate grid gaps, maintaining dense surface
  sc = ax4.scatter(
      valid_px, valid_py,
      c=valid_errors,
      s=2.0, 
      cmap=custom_error_cmap,
      vmin=-vmax_val, vmax=vmax_val,
      alpha=1.0,
      edgecolors="none",
      rasterized=True 
  )
  
  divider = make_axes_locatable(ax4)
  cax = divider.append_axes("right", size="5%", pad=0.1)
  cbar = fig2.colorbar(sc, cax=cax)
  cbar.set_label("Distance From Target (Microns)", rotation=270, labelpad=15, fontsize=12)
  
  if missing_mask.any():
    ax4.legend(loc="upper right", fontsize=11, framealpha=0.85) 

  # Crop bounding box to perfectly align model height with colorbar
  ax4.set_xlim(x_min, x_max); ax4.set_ylim(y_max, y_min) 
  ax4.set_title("Surface Deviation over Ground Truth", fontsize=14, pad=15)
  ax4.set_aspect("equal"); ax4.set_frame_on(False)
  ax4.get_xaxis().set_visible(False); ax4.get_yaxis().set_visible(False)
  for spine in ax4.spines.values(): spine.set_visible(False)

  if output_path:
    base, ext = os.path.splitext(output_path)
    fig2_path = f"{base}_score{ext}"
    fig2.savefig(fig2_path, dpi=200, bbox_inches="tight")
    if not quiet: 
        print(f"Saved 3D viewers to {fig1_path}")
        print(f"Saved scoring plot to {fig2_path}")
  plt.close(fig2)


# ==========================================
# 6. Main Orchestrator
# ==========================================


def main():
  os.environ["CUBLAS_WORKSPACE_CONFIG"] = ":4096:8"
  torch.use_deterministic_algorithms(True, warn_only=False)
  os.environ["PYTHONHASHSEED"] = "42"
  random.seed(42)
  np.random.seed(42)
  torch.manual_seed(42)
  if torch.cuda.is_available():
    torch.cuda.manual_seed_all(42)
    torch.backends.cudnn.deterministic = True
    torch.backends.cudnn.benchmark = False

  parser = argparse.ArgumentParser(
      description="Deterministic Raycast-Seeded Alignment & Validation"
  )
  parser.add_argument("--img", type=str, required=True, help="Target 2D image")
  parser.add_argument(
      "--gt", type=str, required=True, help="Aligned GT mesh (Full STL)"
  )
  parser.add_argument(
      "--recon", type=str, required=True, help="Aligned Recon mesh (Partial STL)"
  )
  parser.add_argument(
      "--k_matrix", type=str, required=True, help="Path to camera_matrix.npy"
  )
  parser.add_argument(
      "--dist_coeff", type=str, required=True, help="Path to dist_coeffs.npy"
  )
  parser.add_argument(
      "--extrinsics",
      type=str,
      required=True,
      help="Path to checkerboard extrinsics.npz",
  )
  parser.add_argument(
      "--print_z",
      type=float,
      default=None,
      help="Exact calculated Z-travel based on layer height",
  )
  parser.add_argument(
      "--threshold",
      type=float,
      default=3.0,
      help="Distance threshold in mm for outlier culling",
  )
  parser.add_argument(
      "--output",
      type=str,
      default=None,
      help="Save path for visualization plot",
  )
  parser.add_argument(
      "--csv_out",
      type=str,
      default=None,
      help="Save path for the summary metrics CSV",
  )
  parser.add_argument(
      "--quiet",
      "-q",
      action="store_true",
      help="Suppress non-essential terminal logging outputs",
  )
  args = parser.parse_args()

  device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

  def load_calib_array(path):
    return np.load(path) if path.endswith(".npy") else np.loadtxt(path)

  K, dist = load_calib_array(args.k_matrix).astype(
      np.float32
  ), load_calib_array(args.dist_coeff).astype(np.float32)

  img_dict = prepare_image_targets(
      args.img, device, K, dist, quiet=args.quiet
  )
  gt_dict = load_and_normalize_meshes_locked(
      args.gt, args.recon, device, quiet=args.quiet
  )

  final_params = run_calibrated_optimization(
      gt_dict,
      img_dict,
      device,
      img_dict["new_K"],
      args.extrinsics,
      args.print_z,
      quiet=args.quiet,
  )
  validation_results = compute_visible_surface_error(
      final_params,
      gt_dict,
      img_dict,
      device,
      dist_threshold_mm=args.threshold,
      quiet=args.quiet,
  )

  if validation_results and args.output:
    project_and_visualize_combined(
        validation_results, img_dict, output_path=args.output, quiet=args.quiet
    )
    csv_path = (
        args.csv_out
        if args.csv_out
        else (
            args.output.replace(".png", "_metrics.csv").replace(
                ".jpg", "_metrics.csv"
            )
        )
    )
    metrics = validation_results["metrics"]

    row_data = {
        "Timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "Ground_Truth_File": os.path.basename(args.gt),
        "Reconstruction_File": os.path.basename(args.recon),
        "Overall_MAE_Microns": metrics["mae"],
        "Surface_DFT_Microns": metrics["surface_dft"],
        "SSIM": metrics["ssim"],
        "PSNR": metrics["psnr"],
        "IoU_Mesh_to_Mesh": metrics["iou_mesh"],
        "IoU_Mesh_to_Image": metrics["iou_image"],
    }

    df_new, file_exists = pd.DataFrame([row_data]), os.path.exists(csv_path)
    df_new.to_csv(
        csv_path,
        mode="a",
        header=not file_exists,
        index=False,
        float_format="%.4f",
    )
    if not args.quiet:
      print(f"Appended run metrics to log file: {csv_path}")


if __name__ == "__main__":
  main()