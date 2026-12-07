"""Rigid registration: symmetry-safe local refine + global FPFH/RANSAC search.

Design contract (the reason this module exists instead of one Open3D call):

1. ``align_local`` tests THREE candidates -- no-ICP identity, bounded ICP from
   identity, bounded ICP from a 180deg yaw seed -- and arbitrates between them on
   the ACTUAL fine point-to-surface metric, not ICP's own fitness. An
   already-correct mesh can never regress (identity is always a candidate).

2. Thresholds are CAPPED (the coarse-to-fine ladder never opens wide) so a started-
   close pair cannot leave its basin. A free global search on a near-symmetric shape
   can flip or tilt into a wrong pose that still scores well; this module never
   takes that risk on a pair that's already close.

3. Point-to-POINT throughout. Point-to-plane lets correspondences slide along the
   surface tangent, which settles in tilted/flipped local minima on near-symmetric
   shapes and can wreck a good init.

4. Rigid only -- no scaling. A wrong scale is a genuine defect and must show up in
   the measurement.

5. Scoring uses exact point-to-triangle distances via Open3D RaycastingScene (BVH),
   not a KD-tree -- deterministic across processes.

Units: the code assumes millimeters by lab convention, but all thresholds are
arguments -- the code itself is unit-agnostic.
"""
import os
import copy

import numpy as np
import open3d as o3d

from .config import DEFAULT_SEED, GLOBAL_YAW_INITS_DEG, MODE_PRESETS, DEFAULT_MODE, preset
from .io import set_global_seed, load_mesh, load_ref_cached, characteristic_length_um
from .measure import (compute_vertex_error_and_delta_nearest, lumped_areas,
                      area_weighted_mean, area_weighted_cte)

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from pathlib import Path

##### CUSTOM FUNCTIONS #####
def plot_and_save_stage(source, target, title, filename):
    # 1. ADAPTIVELY MULTIPLY TARGET DENSITY BY 1.5 (Target = Blue)
    if hasattr(target, 'triangles') and hasattr(target, 'vertices'):
        dense_target = target.sample_points_uniformly(number_of_points=7000)
        ref_pts = np.asarray(dense_target.points)
    else:
        ref_pts = np.asarray(target.vertices if hasattr(target, 'vertices') else target.points)

    # 2. ADAPTIVELY HALVE SOURCE DENSITY (Source = Red)
    if hasattr(source, 'triangles') and hasattr(source, 'vertices'):
        dense_source = source.sample_points_uniformly(number_of_points=7000)
        recon_pts = np.asarray(dense_source.points)
    else:
        recon_pts = np.asarray(source.vertices if hasattr(source, 'vertices') else source.points)

    # 3. SET UP A 2x2 GRID FOR MULTIPLE VIEWS
    fig = plt.figure(figsize=(16, 16))
    fig.suptitle(title, fontsize=20, y=0.95)

    views = [
        {'name': 'Isometric View', 'elev': 30, 'azim': -60, 'pos': 1},
        {'name': 'Front View',     'elev': 0,  'azim': -90, 'pos': 2},
        {'name': 'Right View',     'elev': 0,  'azim': 0,   'pos': 3},
        {'name': 'Overhead View',  'elev': 90, 'azim': -90, 'pos': 4}
    ]

    all_pts = np.vstack((recon_pts, ref_pts))
    max_range = np.array([all_pts[:,0].max()-all_pts[:,0].min(), 
                          all_pts[:,1].max()-all_pts[:,1].min(), 
                          all_pts[:,2].max()-all_pts[:,2].min()]).max() / 2.0
    
    mid_x = (all_pts[:,0].max()+all_pts[:,0].min()) * 0.5
    mid_y = (all_pts[:,1].max()+all_pts[:,1].min()) * 0.5
    mid_z = (all_pts[:,2].max()+all_pts[:,2].min()) * 0.5

    for view in views:
        ax = fig.add_subplot(2, 2, view['pos'], projection='3d')
        ax.scatter(ref_pts[:, 0], ref_pts[:, 1], ref_pts[:, 2], 
                   c='blue', s=1, alpha=0.7, label='Ground Truth')
        ax.scatter(recon_pts[:, 0], recon_pts[:, 1], recon_pts[:, 2], 
                   c='red', s=1, alpha=0.5, label='Reconstruction')

        ax.set_xlim(mid_x - max_range, mid_x + max_range)
        ax.set_ylim(mid_y - max_range, mid_y + max_range)
        ax.set_zlim(mid_z - max_range, mid_z + max_range)
        
        ax.view_init(elev=view['elev'], azim=view['azim'])
        ax.set_title(view['name'], fontsize=14, pad=10)
        
        if view['pos'] == 1:
            ax.legend(loc='upper right')

    plt.tight_layout()
    plt.subplots_adjust(top=0.92) 
    plt.savefig(filename, dpi=200, bbox_inches='tight')
    plt.close(fig)

def get_unique_path(file_path: str | Path) -> Path:
    """Returns a unique Path by appending _1, _2, etc., if the file already exists,
    and automatically creates parent directories if needed.
    """
    path = Path(file_path)
    if path.parent:
        path.parent.mkdir(parents=True, exist_ok=True)
    if not path.exists():
        return path
    
    directory = path.parent
    stem = path.stem
    suffix = path.suffix
    
    counter = 1
    while True:
        new_path = directory / f"{stem}_{counter}{suffix}"
        if not new_path.exists():
            return new_path
        counter += 1

##########

SKIP_THRESH_MM = 3.0

def _kind(obj):
    if isinstance(obj, o3d.geometry.TriangleMesh):
        return "mesh"
    if isinstance(obj, o3d.geometry.PointCloud):
        return "cloud"
    if hasattr(obj, "vertices") and hasattr(obj, "triangles"):
        return "mesh"
    if hasattr(obj, "points"):
        return "cloud"
    raise TypeError(f"expected an Open3D TriangleMesh or PointCloud, got {type(obj)!r}")


def _sample_cloud(cloud, n, rng):
    pts = np.asarray(cloud.points)
    if len(pts) <= n:
        return pts
    idx = rng.choice(len(pts), n, replace=False)
    idx.sort()                       
    return pts[idx]


def _icp_sample(ref, test, n_samples, seed):
    if seed is not None:
        set_global_seed(seed)
    rng = np.random.default_rng(seed if seed is not None else DEFAULT_SEED)
    if _kind(test) == "mesh":
        src = test.sample_points_uniformly(number_of_points=n_samples)
    else:
        src = o3d.geometry.PointCloud(
            o3d.utility.Vector3dVector(_sample_cloud(test, n_samples, rng)))
    if _kind(ref) == "mesh":
        dst = ref.sample_points_uniformly(number_of_points=n_samples)
    else:
        dst = o3d.geometry.PointCloud(
            o3d.utility.Vector3dVector(_sample_cloud(ref, n_samples, rng)))
    for cloud in (src, dst):
        if not cloud.has_normals():
            cloud.estimate_normals()
            pts = np.asarray(cloud.points)
            cloud.orient_normals_towards_camera_location(pts.mean(axis=0))
    return src, dst


def _test_scene(test_mesh):
    test_t = o3d.t.geometry.TriangleMesh.from_legacy(test_mesh)
    scene = o3d.t.geometry.RaycastingScene()
    scene.add_triangles(test_t)
    return scene


def _mean_ref_to_test(test_scene, ref_pts, T, weights=None):
    R = T[:3, :3]
    t = T[:3, 3]
    q = ref_pts @ R - R.T @ t  
    query = o3d.core.Tensor(q.astype(np.float32))
    nearest = test_scene.compute_closest_points(query)["points"].numpy().astype(np.float64)
    d = np.linalg.norm(q - nearest, axis=1)
    if weights is None:
        return float(np.mean(d))
    w = np.asarray(weights, dtype=np.float64)
    keep = w > 0.0
    return float((w[keep] * d[keep]).sum() / w[keep].sum())


CLOUD_REFEREE_SAMPLE = 50_000     

def _make_referee(ref, test, seed=DEFAULT_SEED, area_referee=False):
    rk, tk = _kind(ref), _kind(test)
    rng = np.random.default_rng(seed if seed is not None else DEFAULT_SEED)

    if tk == "mesh":
        scene = _test_scene(test)
        if rk == "mesh":
            ref_pts = np.asarray(ref.vertices)
            w = lumped_areas(ref) if area_referee else None
        else:
            ref_pts = _sample_cloud(ref, CLOUD_REFEREE_SAMPLE, rng)
            w = None

        def score_fn(T):
            return _mean_ref_to_test(scene, ref_pts, T, weights=w)

        return score_fn, score_fn(np.eye(4))

    if rk == "mesh":
        ref_t = o3d.t.geometry.TriangleMesh.from_legacy(ref)
        scene = o3d.t.geometry.RaycastingScene()
        scene.add_triangles(ref_t)
        test_pts = _sample_cloud(test, CLOUD_REFEREE_SAMPLE, rng)

        def score_fn(T):
            R, t = T[:3, :3], T[:3, 3]
            q = test_pts @ R.T + t
            query = o3d.core.Tensor(q.astype(np.float32))
            nearest = scene.compute_closest_points(query)["points"].numpy().astype(np.float64)
            return float(np.mean(np.linalg.norm(q - nearest, axis=1)))

        return score_fn, score_fn(np.eye(4))

    from scipy.spatial import cKDTree
    ref_pts = _sample_cloud(ref, CLOUD_REFEREE_SAMPLE, rng)
    test_pts = _sample_cloud(test, CLOUD_REFEREE_SAMPLE, rng)
    tree_ref = cKDTree(ref_pts)

    def score_fn(T):
        R, t = T[:3, :3], T[:3, 3]
        moved = test_pts @ R.T + t
        moved_tree = cKDTree(moved)          
        d_tr, _ = tree_ref.query(moved, k=1)      
        d_rt, _ = moved_tree.query(ref_pts, k=1)  
        return float(0.5 * (d_tr.mean() + d_rt.mean()))

    return score_fn, score_fn(np.eye(4))


REFINE_ENGINE = os.environ.get("MESHALIGN_REFINE_ENGINE", "o3d")


def _gicp_run_ladder(src, dst, T0, ladder, max_iter):
    import small_gicp
    src_pts = np.ascontiguousarray(np.asarray(src.points), dtype=np.float64)
    dst_pts = np.ascontiguousarray(np.asarray(dst.points), dtype=np.float64)
    T = np.asarray(T0, dtype=np.float64)
    ds_res = max(min(float(ladder[-1]), 1.0), 0.05) if ladder else 1.0
    for thresh in ladder:
        res = small_gicp.align(
            dst_pts, src_pts, T,                    
            registration_type="GICP",
            downsampling_resolution=ds_res,
            max_correspondence_distance=float(thresh),
            max_iterations=int(max_iter),
        )
        T = np.asarray(res.T_target_source)
    return T


def _adaptive_run_ladder(src, dst, T0, first_thresh, max_iter, ladder_eps=0.0,
                         floor_mm=None, factor=2.0, max_rungs=10):
    if floor_mm is None:
        _dp = np.asarray(dst.points)
        _, _, _vt = np.linalg.svd(_dp - _dp.mean(axis=0), full_matrices=False)
        _proj = (_dp - _dp.mean(axis=0)) @ _vt.T
        _ext = float((_proj.max(axis=0) - _proj.min(axis=0)).max())
        floor_mm = max(1e-3 * _ext, 0.01)
    T = np.asarray(T0, dtype=np.float64)
    thresh = float(first_thresh)
    for _ in range(int(max_rungs)):
        reg = o3d.pipelines.registration.registration_icp(
            src, dst, thresh, T,
            o3d.pipelines.registration.TransformationEstimationPointToPoint(False),
            o3d.pipelines.registration.ICPConvergenceCriteria(max_iteration=max_iter),
        )
        T_new = reg.transformation
        if ladder_eps > 0.0 and np.linalg.norm(T_new - T) < ladder_eps:
            return np.asarray(T_new)
        T = np.asarray(T_new)
        thresh = max(factor * float(reg.inlier_rmse), floor_mm)
    return T


def _resolve_refine_engine(explicit=None):
    return explicit if explicit is not None else REFINE_ENGINE


def align_local(ref_mesh, test_mesh, src, dst, base_score,
                yaw_inits_deg=(0.0, 180.0), src_pts=None, ref_pts=None,
                return_scores=False, verbose=True,
                ladder=None, max_iter=None, ladder_eps=0.0, score_fn=None,
                refine_engine=None, adaptive_ladder=False,
                area_referee=False, arb_beta=0.25, arb_phi=0.01):
    src_c = np.asarray(src.points).mean(axis=0) if src_pts is None else src_pts.mean(axis=0)
    ref_c = np.asarray(dst.points).mean(axis=0) if ref_pts is None else ref_pts.mean(axis=0)

    inits = [(_yaw_init(src_c, ref_c, d) if d != 0.0 else np.eye(4)) for d in yaw_inits_deg]

    _dev = _resolve_icp_device()
    _engine = _resolve_refine_engine(refine_engine)
    _tensor_icp = None
    if _engine == "gicp":
        pass    
    elif _dev is not None:
        try:
            _tensor_icp = _TensorICP(src, dst, _dev)
        except Exception as _e:
            print(f"tensor-ICP unavailable ({_e!r}); falling back to CPU ICP")
            _tensor_icp = None

    def run_ladder(T0):
        T = T0
        lad = ladder if ladder is not None else (4.0, 3.0, 2.0, 1.0, 0.5)
        mi = max_iter if max_iter is not None else 200
        if adaptive_ladder:
            return _adaptive_run_ladder(src, dst, T, lad[0], mi, ladder_eps)
        if _engine == "gicp":
            return _gicp_run_ladder(src, dst, T, lad, mi)
        if _tensor_icp is not None:
            return _tensor_icp.run_ladder(T, lad, mi, ladder_eps)
            
        for thresh in lad:
            reg = o3d.pipelines.registration.registration_icp(
                src, dst, thresh, T,
                o3d.pipelines.registration.TransformationEstimationPointToPoint(False),
                o3d.pipelines.registration.ICPConvergenceCriteria(max_iteration=mi),
            )
            
            # INJECT 4-DOF CONSTRAINT: Lock Pitch and Roll, allow XYZ translation and Z-Yaw
            current_T = np.copy(reg.transformation)
            yaw = np.arctan2(current_T[1, 0], current_T[0, 0])
            cos_y = np.cos(yaw)
            sin_y = np.sin(yaw)
            Rz = np.array([
                [cos_y, -sin_y, 0.0],
                [sin_y,  cos_y, 0.0],
                [  0.0,    0.0, 1.0]
            ])
            current_T[:3, :3] = Rz
            
            if ladder_eps > 0.0 and np.linalg.norm(current_T - T) < ladder_eps:
                T = current_T
                break   
            T = current_T
        return T

    _arb_areas = lumped_areas(ref_mesh) if (area_referee and score_fn is None) else None

    if score_fn is not None:
        mae_identity = score_fn(np.eye(4))
    else:
        err_identity, _ = compute_vertex_error_and_delta_nearest(ref_mesh, test_mesh)
        if area_referee:
            mae_identity = area_weighted_mean(err_identity, _arb_areas)
        else:
            mae_identity = float(np.mean(np.abs(err_identity)))

    def _arb_score(T):
        if score_fn is not None:
            return score_fn(T)
        mesh_c = copy.deepcopy(test_mesh)
        mesh_c.transform(T)
        err, _ = compute_vertex_error_and_delta_nearest(ref_mesh, mesh_c)
        ad = np.abs(err)
        if area_referee:
            s = area_weighted_mean(ad, _arb_areas)
            if arb_beta > 0.0:
                s += arb_beta * area_weighted_cte(ad, _arb_areas, arb_phi)
            return s
        return float(ad.mean() + 0.5 * np.percentile(ad, 95))

    scores = {None: mae_identity}
    best_T, best_mae, best_deg = np.eye(4), _arb_score(np.eye(4)), None
    
    for deg, T0 in zip(yaw_inits_deg, inits):
        T = run_ladder(T0)
        if score_fn is not None:
            mae = score_fn(T)
            arb = mae            
        else:
            mesh_c = copy.deepcopy(test_mesh)
            mesh_c.transform(T)
            err, _ = compute_vertex_error_and_delta_nearest(ref_mesh, mesh_c)
            ad = np.abs(err)
            if area_referee:
                mae = area_weighted_mean(ad, _arb_areas)
                arb = mae
                if arb_beta > 0.0:
                    arb += arb_beta * area_weighted_cte(ad, _arb_areas, arb_phi)
            else:
                mae = float(ad.mean())
                arb = float(ad.mean() + 0.5 * np.percentile(ad, 95))
        scores[deg] = mae
        if arb < best_mae:
            best_T, best_mae, best_deg = T, arb, deg

    if best_deg is None:
        if verbose:
            print(f"ICP local-refine did not improve surface error "
                  f"({mae_identity*1000:.1f} -> {best_mae*1000:.1f} um); keeping original pose.")
        return (np.eye(4), scores) if return_scores else np.eye(4)
    
    ang_deg = np.degrees(np.arccos(np.clip((np.trace(best_T[:3, :3]) - 1.0) / 2.0, -1.0, 1.0)))
    
    if verbose:
        print(f"ICP local-refined (already aligned, fit {base_score:.3f} mm; "
              f"surface DFT {mae_identity*1000:.1f} -> {best_mae*1000:.1f} um, "
              f"best yaw {best_deg:.0f}deg, rotation {ang_deg:.2f}deg).")
    return (best_T, scores) if return_scores else best_T


##### REVERTED YAW CODE #####
def _yaw_init(src_centroid, ref_centroid, deg):
    """Aligns centroids naturally across all XYZ axes and applies yaw rotation."""
    a = np.radians(deg)
    Rz = np.array([
        [ np.cos(a), -np.sin(a), 0.0],
        [ np.sin(a),  np.cos(a), 0.0],
        [ 0.0,        0.0,       1.0]
    ])
    
    T0 = np.eye(4)
    T0[:3, :3] = Rz
    
    # Target centroid: match Ref perfectly in X, Y, and Z
    T0[:3, 3] = ref_centroid - (Rz @ src_centroid)
    
    return T0
##########


ICP_DEVICE = os.environ.get("MESHALIGN_ICP_DEVICE", "cpu")

def _resolve_icp_device():
    global _ICP_DEVICE_RESOLVED
    if "_ICP_DEVICE_RESOLVED" not in globals():
        dev = ICP_DEVICE
        if dev == "auto":   
            dev = "cuda:0" if o3d.core.cuda.is_available() else None
        elif dev in ("cpu", ""):
            dev = None
        _ICP_DEVICE_RESOLVED = dev
    return _ICP_DEVICE_RESOLVED


class _TensorICP:
    def __init__(self, src, dst, device):
        self.device = o3d.core.Device(device)
        self.src_t = o3d.t.geometry.PointCloud(o3d.core.Tensor(
            np.ascontiguousarray(np.asarray(src.points), dtype=np.float32)).to(self.device))
        self.dst_t = o3d.t.geometry.PointCloud(o3d.core.Tensor(
            np.ascontiguousarray(np.asarray(dst.points), dtype=np.float32)).to(self.device))
        self.estimation = o3d.t.pipelines.registration.TransformationEstimationPointToPoint()

    def run_ladder(self, T0, ladder, max_iter, ladder_eps=0.0):
        T = np.eye(4, dtype=np.float64)
        T[:] = T0
        for thresh in ladder:
            reg = o3d.t.pipelines.registration.icp(
                self.src_t, self.dst_t, float(thresh),
                o3d.core.Tensor(T.astype(np.float32)).to(self.device),
                self.estimation,
                o3d.t.pipelines.registration.ICPConvergenceCriteria(
                    max_iteration=int(max_iter)),
            )
            T_new = reg.transformation.cpu().numpy().astype(np.float64)
            if ladder_eps > 0.0 and np.linalg.norm(T_new - T) < ladder_eps:
                return T_new
            T = T_new
        return T


def _fpfh_features(pcd, voxel):
    d = pcd.voxel_down_sample(voxel)
    d.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2, max_nn=30))
    f = o3d.pipelines.registration.compute_fpfh_feature(
        d, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5, max_nn=100))
    return d, f


def _ransac_draw(src_down, dst_down, src_fpfh, dst_fpfh, voxel,
                 mutual_filter=False):
    r = o3d.pipelines.registration.registration_ransac_based_on_feature_matching(
        src_down, dst_down, src_fpfh, dst_fpfh, mutual_filter, voxel * 1.5,
        o3d.pipelines.registration.TransformationEstimationPointToPoint(False), 3,
        [o3d.pipelines.registration.CorrespondenceCheckerBasedOnEdgeLength(0.9),
         o3d.pipelines.registration.CorrespondenceCheckerBasedOnDistance(voxel * 1.5)],
        o3d.pipelines.registration.RANSACConvergenceCriteria(200000, 0.999))
    return r.transformation


def align_global(src, dst, src_pts, ref_pts, base_score, test_scene=None,
                 yaw_inits_deg=(0.0, 90.0, 180.0, 270.0), ransac_attempts=None,
                 verbose=True, ladder=None, max_iter=None, ladder_eps=0.0,
                 score_fn=None, refine_engine=None, fgr_seed=False,
                 symmetry_sweep=False, adaptive_ladder=False,
                 gate_k=None, fine_ref_pts=None, fine_ref_weights=None):
                 
    src_c = src_pts.mean(axis=0)
    ref_c = ref_pts.mean(axis=0)

    _dev = _resolve_icp_device()
    _engine = _resolve_refine_engine(refine_engine)
    _tensor_icp = None
    if _engine == "gicp":
        pass    
    elif _dev is not None:
        try:
            _tensor_icp = _TensorICP(src, dst, _dev)
        except Exception as _e:          
            print(f"tensor-ICP unavailable ({_e!r}); falling back to CPU ICP")
            _tensor_icp = None

    yaw_inits = [_yaw_init(src_c, ref_c, d) for d in yaw_inits_deg]

    #####CUSTOM VOXEL ADAPTIVE SIZING#####
    src_diag = float(np.linalg.norm(src_pts.max(axis=0) - src_pts.min(axis=0)))
    dst_diag = float(np.linalg.norm(ref_pts.max(axis=0) - ref_pts.min(axis=0)))

    min_diag = min(src_diag, dst_diag)
    adaptive_voxel = min_diag / 40.0
    voxel = max(adaptive_voxel, 0.5) 

    src_down, src_fpfh = _fpfh_features(src, voxel)
    dst_down, dst_fpfh = _fpfh_features(dst, voxel)
    ##########
    
    def ransac_init(mutual_filter=False):
        return _ransac_draw(src_down, dst_down, src_fpfh, dst_fpfh, voxel,
                           mutual_filter)

    n_attempts = ransac_attempts if ransac_attempts is not None else 10
    inits = yaw_inits + [ransac_init() for _ in range(n_attempts)]

    if gate_k is not None and len(inits) > int(gate_k):
        def _raw_score(T0):
            if score_fn is not None:
                return score_fn(T0)
            return _mean_ref_to_test(test_scene, ref_pts, T0)
        ranked = sorted(inits, key=_raw_score)
        inits = ranked[:int(gate_k)]
        if verbose:
            print(f"coarse gate: kept {len(inits)}/{len(ranked)} inits for the ladder")

    if fgr_seed:
        try:
            fgr = o3d.pipelines.registration.registration_fgr_based_on_feature_matching(
                src_down, dst_down, src_fpfh, dst_fpfh,
                o3d.pipelines.registration.FastGlobalRegistrationOption(
                    maximum_correspondence_distance=voxel * 1.5))
            inits.append(fgr.transformation)
        except Exception as _e:
            print(f"fgr candidate unavailable ({_e!r}); skipping")

    def run_icp(T):
        lad = ladder if ladder is not None else (15.0, 5.0, 2.0, 1.0, 0.5)
        mi = max_iter if max_iter is not None else 200
        
        if adaptive_ladder:
            return _adaptive_run_ladder(src, dst, T, lad[0], mi, ladder_eps)
        if _engine == "gicp":
            return _gicp_run_ladder(src, dst, T, lad, mi)
        if _tensor_icp is not None:
            return _tensor_icp.run_ladder(T, lad, mi, ladder_eps)
            
        for thresh in lad:
            reg = o3d.pipelines.registration.registration_icp(
                src, dst, thresh, T,
                o3d.pipelines.registration.TransformationEstimationPointToPoint(False),
                o3d.pipelines.registration.ICPConvergenceCriteria(max_iteration=mi),
            )
            
            # INJECT 4-DOF CONSTRAINT: Lock Pitch and Roll, allow XYZ translation and Z-Yaw
            current_T = np.copy(reg.transformation)
            yaw = np.arctan2(current_T[1, 0], current_T[0, 0])
            cos_y = np.cos(yaw)
            sin_y = np.sin(yaw)
            Rz = np.array([
                [cos_y, -sin_y, 0.0],
                [sin_y,  cos_y, 0.0],
                [  0.0,    0.0, 1.0]
            ])
            current_T[:3, :3] = Rz
            
            if ladder_eps > 0.0 and np.linalg.norm(current_T - T) < ladder_eps:
                T = current_T
                break   
            T = current_T
            
        return T

    best_T, best_score = None, np.inf
    scored = []                     
    for T0 in inits:
        T = run_icp(T0)
        if score_fn is not None:
            s = score_fn(T)
        else:
            s = _mean_ref_to_test(test_scene, ref_pts, T)
        scored.append((s, T))
        if s < best_score:
            best_score, best_T = s, T

    if symmetry_sweep and best_T is not None:
        import itertools as _it
        ref_c = ref_pts.mean(axis=0)
        n_sw = 0
        for _perm in _it.permutations(range(3)):
            for _signs in _it.product((1, -1), repeat=3):
                M = np.zeros((3, 3))
                for _i, _j in enumerate(_perm):
                    M[_i, _j] = _signs[_i]
                if round(np.linalg.det(M)) != 1:
                    continue
                R = M @ best_T[:3, :3]
                t = best_T[:3, 3] + ref_c - M @ ref_c
                T0s = np.eye(4); T0s[:3, :3] = R; T0s[:3, 3] = t
                T_sw = run_icp(T0s)
                if score_fn is not None:
                    s_sw = score_fn(T_sw)
                else:
                    s_sw = _mean_ref_to_test(test_scene, ref_pts, T_sw)
                scored.append((s_sw, T_sw))
                if s_sw < best_score:
                    best_score, best_T = s_sw, T_sw
                n_sw += 1
        if verbose:
            print(f"symmetry sweep: {n_sw} cube-group mates refined; best fit now "
                  f"{best_score:.4f} mm")

    if fine_ref_pts is not None and len(scored) > 1:
        def _fine_score(T):
            if score_fn is not None:
                return score_fn(T)
            return _mean_ref_to_test(test_scene, fine_ref_pts, T,
                                     weights=fine_ref_weights)
        top = sorted(scored, key=lambda c: c[0])[:3]
        fine_best_s, fine_best_T = min(((_fine_score(T), T) for _, T in top),
                                       key=lambda c: c[0])
        fine_identity = _fine_score(np.eye(4))
        if verbose and len(top) > 1:
            coarse = [f"{s:.4f}" for s, _ in top]
            fine = [f"{_fine_score(T):.4f}" for _, T in top]
            print(f"fine re-arbitration: coarse [{', '.join(coarse)}] -> "
                  f"fine [{', '.join(fine)}] mm (identity {fine_identity:.4f})")
        best_T, best_score = fine_best_T, fine_best_s
        base_score_for_gate = fine_identity
    else:
        base_score_for_gate = base_score

    T = best_T
    icp_score = best_score
    if icp_score >= base_score_for_gate:
        if verbose:
            print(f"ICP rejected (fit {icp_score:.3f} >= original {base_score:.3f} mm); "
                  f"keeping original pose.")
        return np.eye(4)

    if verbose:
        rivals = []
        for s_r, T_r in scored:
            if s_r > icp_score * 1.02 or s_r <= icp_score:
                continue
            dR = T_r[:3, :3] @ T[:3, :3].T
            dang = np.degrees(np.arccos(np.clip((np.trace(dR) - 1.0) / 2.0, -1.0, 1.0)))
            dtr = float(np.linalg.norm(T_r[:3, 3] - T[:3, 3]))
            if dang > 5.0 or dtr > 2.0:
                rivals.append((s_r, dang, dtr))
        if rivals:
            worst = min(rivals, key=lambda r: r[0])
            print(f"[meshalign] AMBIGUOUS POSE advisory: {len(rivals)} rival pose(s) "
                  f"score within 2% of the winner ({icp_score:.4f} mm; best rival "
                  f"{worst[0]:.4f} mm at {worst[1]:.1f} deg / {worst[2]:.2f} mm off) "
                  f"-- the part's asymmetry is near the noise floor; treat the "
                  f"pose as weakly determined and verify before trusting "
                  f"measurements.")

    R = T[:3, :3]
    t = T[:3, 3]
    ang_deg = np.degrees(np.arccos(np.clip((np.trace(R) - 1.0) / 2.0, -1.0, 1.0)))
    if verbose:
        print(f"ICP applied: rotation {ang_deg:.2f}deg, translation {np.linalg.norm(t):.2f} mm "
              f"(fit {base_score:.3f} -> {icp_score:.3f} mm)")
    return T


def _goicp_candidate(ref_mesh, test_mesh, timeout_s=600, seed=DEFAULT_SEED):
    try:
        import py_simple_go_icp_interface as gi
    except ImportError:
        print("go-icp candidate unavailable: py_simple_go_icp_interface not "
              "installed; accuracy mode falls back to the tuned solver alone.")
        return None

    import multiprocessing as mp
    set_global_seed(seed)
    ref_v = np.asarray(ref_mesh.sample_points_uniformly(
        number_of_points=5000).points)
    test_v = np.asarray(test_mesh.sample_points_uniformly(
        number_of_points=5000).points)
    try:
        with mp.get_context("spawn").Pool(1) as pool:
            async_ = pool.apply_async(
                _goicp_worker, (ref_v, test_v, 0, 250))
            rot, t = async_.get(timeout=timeout_s)
    except mp.TimeoutError:
        print(f"go-icp candidate timed out after {timeout_s}s "
              "(near-symmetric part: branch-and-bound never prunes); skipping.")
        return None
    except Exception as e:
        print(f"go-icp candidate errored ({e!r}); skipping.")
        return None
    T = np.eye(4)
    T[:3, :3] = rot
    T[:3, 3] = t
    return T


def _goicp_worker(ref_v, test_v, seed, n):
    import py_simple_go_icp_interface as gi
    rot, t = gi.go_icp_match(ref_v, test_v, random_seed=seed,
                             random_downsample=n, print_output=False)
    return rot, t


def _goicp_arbitrate(ref_mesh, test_mesh, T_ma, timeout_s, verbose=True,
                     seed=DEFAULT_SEED, area_referee=False):
    if verbose:
        print("accuracy mode: running the Go-ICP candidate -- WARNING: "
              "prone to wrong poses on near-symmetric geometry; it is "
              "arbitrated on the fine DFT and cannot regress the result.")
    T_gi = _goicp_candidate(ref_mesh, test_mesh, timeout_s, seed=seed)
    if T_gi is None:
        return T_ma

    _w = lumped_areas(ref_mesh) if area_referee else None

    def _score(T):
        m = copy.deepcopy(test_mesh)
        m.transform(T)
        errs, _ = compute_vertex_error_and_delta_nearest(ref_mesh, m)
        if _w is None:
            return float(np.mean(np.abs(errs)))
        return area_weighted_mean(errs, _w)

    s_ma, s_gi = _score(T_ma), _score(T_gi)
    if s_gi < s_ma:
        if verbose:
            print(f"go-icp candidate won arbitration "
                  f"(fine DFT {s_ma*1000:.1f} -> {s_gi*1000:.1f} um) -- "
                  f"advisory cross-check; verify before trusting.")
        return T_gi
    if verbose:
        print(f"go-icp candidate rejected "
              f"(fine DFT {s_gi*1000:.1f} >= {s_ma*1000:.1f} um); "
              f"keeping the tuned-solver pose.")
    return T_ma


def _teaser_candidate(ref_mesh, test_mesh, noise_bound=None, seed=DEFAULT_SEED):
    try:
        import teaserpp_python as tp
    except ImportError:
        print("teaser candidate unavailable: teaserpp_python not installed; "
              "accuracy mode falls back to the remaining candidates alone.")
        return None
    from scipy.spatial import cKDTree

    set_global_seed(seed)
    src, dst = _icp_sample(ref_mesh, test_mesh, 5000, seed)   
    src_pts = np.asarray(src.points)
    dst_pts = np.asarray(dst.points)
    voxel = float(np.linalg.norm(dst_pts.max(axis=0) - dst_pts.min(axis=0))) / 50.0
    sd = src.voxel_down_sample(voxel)
    dd = dst.voxel_down_sample(voxel)
    sd.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2, max_nn=30))
    dd.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2, max_nn=30))
    sf = o3d.pipelines.registration.compute_fpfh_feature(
        sd, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5, max_nn=100))
    df = o3d.pipelines.registration.compute_fpfh_feature(
        dd, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5, max_nn=100))
    nn = cKDTree(np.asarray(df.data).T).query(np.asarray(sf.data).T, k=1)[1]
    src_matched = np.asarray(sd.points)
    dst_matched = np.asarray(dd.points)[nn]

    p = tp.RobustRegistrationSolver.Params()
    p.estimate_scaling = False                     
    p.noise_bound = float(noise_bound) if noise_bound is not None else max(voxel * 1.5, 0.05)
    solver = tp.RobustRegistrationSolver(p)
    try:
        sol = solver.solve(src_matched.T.astype(np.float64),
                           dst_matched.T.astype(np.float64))
    except Exception as e:
        print(f"teaser candidate errored ({e!r}); skipping.")
        return None
    T = np.eye(4)
    T[:3, :3] = np.asarray(sol.rotation)
    T[:3, 3] = np.asarray(sol.translation).ravel()
    if not np.isfinite(T).all():
        print("teaser candidate returned a non-finite transform; skipping.")
        return None
    return T


def _teaser_arbitrate(ref_mesh, test_mesh, T_ma, verbose=True,
                      seed=DEFAULT_SEED, noise_bound=None, area_referee=False):
    if verbose:
        print("accuracy mode: running the TEASER++ candidate (certifiable TLS; "
              "arbitrated on the fine DFT, cannot regress).")
    T_te = _teaser_candidate(ref_mesh, test_mesh, noise_bound=noise_bound, seed=seed)
    if T_te is None:
        return T_ma

    _w = lumped_areas(ref_mesh) if area_referee else None

    def _score(T):
        m = copy.deepcopy(test_mesh)
        m.transform(T)
        errs, _ = compute_vertex_error_and_delta_nearest(ref_mesh, m)
        if _w is None:
            return float(np.mean(np.abs(errs)))
        return area_weighted_mean(errs, _w)

    s_ma, s_te = _score(T_ma), _score(T_te)
    if s_te < s_ma:
        if verbose:
            print(f"teaser candidate won arbitration "
                  f"(fine DFT {s_ma*1000:.1f} -> {s_te*1000:.1f} um) -- "
                  f"advisory cross-check; verify before trusting.")
        return T_te
    if verbose:
        print(f"teaser candidate rejected "
              f"(fine DFT {s_te*1000:.1f} >= {s_ma*1000:.1f} um); "
              f"keeping the tuned-solver pose.")
    return T_ma


def register(ref_mesh, test_mesh, n_samples=None, seed=None,
             yaw_inits_deg=(0.0, 90.0, 180.0, 270.0), verbose=True,
             mode=DEFAULT_MODE, **overrides):
    p = preset(mode, **overrides)
    _ar = bool(p.get("area_referee", False))
    _abeta = float(p.get("arb_beta", 0.25))
    _aphi = float(p.get("arb_phi", 0.01))
    rk, tk = _kind(ref_mesh), _kind(test_mesh)
    
    _sr_setting = p.get("scale_relative", False)
    skip_thresh = SKIP_THRESH_MM
    if _sr_setting is True or _sr_setting == "auto":
        L = characteristic_length_um(mesh=ref_mesh) / 1000.0
        _engage = True if _sr_setting is True else not (20.0 <= L <= 250.0)
        if _engage:
            _f = L / 100.0
            skip_thresh = 0.03 * L
            p = dict(p)
            p["local_ladder"] = tuple(max(0.01, f * L) for f in (0.04, 0.015, 0.005))
            p["global_ladder"] = tuple(max(0.01, f * L) for f in (0.15, 0.05, 0.02, 0.005))
            if p.get("ladder_eps_mm") is not None:
                p["ladder_eps_mm"] = max(1e-7, p["ladder_eps_mm"] * _f)
            if p.get("voxel_pitch_mm") is not None:
                p["voxel_pitch_mm"] = max(1e-4, p["voxel_pitch_mm"] * _f)
                
    if _kind(test_mesh) == "cloud" and p.get("ransac_attempts") is not None:
        p["ransac_attempts"] = max(int(p["ransac_attempts"]), 5)
        
    n_samples = n_samples if n_samples is not None else p["n_samples"]
    mesh_mesh = (rk == "mesh" and tk == "mesh")
    src, dst = _icp_sample(ref_mesh, test_mesh, n_samples, seed)
    src_pts = np.asarray(src.points)
    ref_pts = np.asarray(dst.points)

    if mesh_mesh:
        test_scene = _test_scene(test_mesh)
        base_score = _mean_ref_to_test(test_scene, ref_pts, np.eye(4))
        _engine = p.get("refine_engine")
        _fgr = bool(p.get("fgr_seed", False))
        _sweep = bool(p.get("symmetry_sweep", False))
        _adapt = bool(p.get("adaptive_ladder", False))
        _gate_k = p.get("global_gate_k")
        if base_score < skip_thresh:
            T = align_local(ref_mesh, test_mesh, src, dst, base_score, verbose=verbose,
                            ladder=p["local_ladder"], max_iter=p["icp_max_iter"],
                            ladder_eps=p.get("ladder_eps_mm", 0.0),
                            refine_engine=_engine, adaptive_ladder=_adapt,
                            area_referee=_ar, arb_beta=_abeta, arb_phi=_aphi)
        else:
            T = align_global(src, dst, src_pts, ref_pts, base_score, test_scene,
                             yaw_inits_deg=yaw_inits_deg, verbose=verbose,
                             ransac_attempts=p["ransac_attempts"],
                             ladder=p["global_ladder"], max_iter=p["icp_max_iter"],
                             ladder_eps=p.get("ladder_eps_mm", 0.0),
                             refine_engine=_engine, fgr_seed=_fgr,
                             symmetry_sweep=_sweep, adaptive_ladder=_adapt,
                             gate_k=_gate_k,
                             fine_ref_pts=(np.asarray(ref_mesh.vertices)
                                           if p.get("fine_rearbitrate", False) else None),
                             fine_ref_weights=(lumped_areas(ref_mesh)
                                               if (p.get("fine_rearbitrate", False)
                                                   and _ar) else None))
    else:
        score_fn, base_score = _make_referee(ref_mesh, test_mesh, seed=seed,
                                              area_referee=_ar)
        _engine = p.get("refine_engine")
        _fgr = bool(p.get("fgr_seed", False))
        _sweep = bool(p.get("symmetry_sweep", False))
        _adapt = bool(p.get("adaptive_ladder", False))
        if base_score < skip_thresh:
            T = align_local(ref_mesh, test_mesh, src, dst, base_score, verbose=verbose,
                            ladder=p["local_ladder"], max_iter=p["icp_max_iter"],
                            ladder_eps=p.get("ladder_eps_mm", 0.0),
                            score_fn=score_fn, refine_engine=_engine,
                            adaptive_ladder=_adapt,
                            area_referee=_ar, arb_beta=_abeta, arb_phi=_aphi)
        else:
            T = align_global(src, dst, src_pts, ref_pts, base_score,
                             yaw_inits_deg=yaw_inits_deg, verbose=verbose,
                             ransac_attempts=p["ransac_attempts"],
                             ladder=p["global_ladder"], max_iter=p["icp_max_iter"],
                             ladder_eps=p.get("ladder_eps_mm", 0.0),
                             score_fn=score_fn, refine_engine=_engine,
                             fgr_seed=_fgr, symmetry_sweep=_sweep,
                             adaptive_ladder=_adapt)

    if p.get("goicp_refine") and mesh_mesh:
        T = _goicp_arbitrate(ref_mesh, test_mesh, T,
                             timeout_s=p.get("goicp_timeout_s", 600),
                             verbose=verbose, seed=seed if seed is not None else DEFAULT_SEED,
                             area_referee=_ar)
                             
    if p.get("teaser_refine") and mesh_mesh:
        T = _teaser_arbitrate(ref_mesh, test_mesh, T, verbose=verbose,
                              seed=seed if seed is not None else DEFAULT_SEED,
                              noise_bound=p.get("teaser_noise_bound"),
                              area_referee=_ar)
    return T


icp_register = register


def _default_prefix(ref_stl_path, test_stl_path):
    ref_name = os.path.splitext(os.path.basename(ref_stl_path))[0]
    test_name = os.path.splitext(os.path.basename(test_stl_path))[0]
    return f"{ref_name}_vs_{test_name}"


def align_local_to_reference(ref_stl_path, test_stl_path, out_dir, prefix=None,
                             seed=DEFAULT_SEED, save_stl=True):
    ref_mesh = load_ref_cached(ref_stl_path)
    test_mesh = load_mesh(test_stl_path)
    os.makedirs(out_dir, exist_ok=True)
    if prefix is None:
        prefix = _default_prefix(ref_stl_path, test_stl_path)

    src, dst = _icp_sample(ref_mesh, test_mesh, 25000, seed)
    src_pts = np.asarray(src.points)
    ref_pts = np.asarray(dst.points)
    test_scene = _test_scene(test_mesh)
    base_score = _mean_ref_to_test(test_scene, ref_pts, np.eye(4))

    best_T, scores = align_local(ref_mesh, test_mesh, src, dst, base_score,
                                 yaw_inits_deg=(0.0, 180.0),
                                 src_pts=src_pts, ref_pts=ref_pts,
                                 return_scores=True)

    aligned = copy.deepcopy(test_mesh)
    aligned.transform(best_T)
    aligned.compute_vertex_normals()
    aligned_stl_path = os.path.join(out_dir, f"{prefix}_aligned.stl")
    if save_stl:
        best_deg = min((k for k in scores if k is not None), key=lambda k: scores[k],
                       default=None)
        best_mae = scores[best_deg] if best_deg is not None else scores[None]
        o3d.io.write_triangle_mesh(aligned_stl_path, aligned)
        print(f"Local-aligned mesh saved to: {aligned_stl_path} "
              f"(best yaw {best_deg}deg, DFT {best_mae*1000:.1f} um, fit {base_score:.3f} mm)")
    print(f"  local scores (mae_um): identity={scores[None]*1000:.1f}  "
          + "  ".join(f"{d}deg={scores[d]*1000:.1f}" for d in (0.0, 180.0) if d in scores))
    return aligned, best_T, aligned_stl_path, scores


def align_global_to_reference(ref_stl_path, test_stl_path, out_dir, prefix=None,
                              seed=DEFAULT_SEED, yaw_inits_deg=GLOBAL_YAW_INITS_DEG,
                              save_stl=True):
    ref_mesh = load_ref_cached(ref_stl_path)
    test_mesh = load_mesh(test_stl_path)
    os.makedirs(out_dir, exist_ok=True)
    if prefix is None:
        prefix = _default_prefix(ref_stl_path, test_stl_path)

    src, dst = _icp_sample(ref_mesh, test_mesh, 25000, seed)
    src_pts = np.asarray(src.points)
    ref_pts = np.asarray(dst.points)
    test_scene = _test_scene(test_mesh)
    base_score = _mean_ref_to_test(test_scene, ref_pts, np.eye(4))

    T = align_global(src, dst, src_pts, ref_pts, base_score, test_scene,
                     yaw_inits_deg=yaw_inits_deg)
    aligned = copy.deepcopy(test_mesh)
    aligned.transform(T)
    aligned.compute_vertex_normals()
    aligned_stl_path = os.path.join(out_dir, f"{prefix}_aligned.stl")
    if save_stl:
        o3d.io.write_triangle_mesh(aligned_stl_path, aligned)
        print(f"Global-aligned mesh saved to: {aligned_stl_path}")
    return aligned, T, aligned_stl_path


def _align_test(ref_mesh, test_mesh, seed, yaw_inits_deg, verbose=True, mode=DEFAULT_MODE):
    tmesh = copy.deepcopy(test_mesh)
    T = register(ref_mesh, tmesh, seed=seed, yaw_inits_deg=yaw_inits_deg,
                 verbose=verbose, mode=mode)
    tmesh.transform(T)

    ##### CUSTOM STL EXPORT #####
    recon_path = get_unique_path("../aligned_stls/hunyuan_recon_aligned.stl")

    o3d.io.write_triangle_mesh(str(recon_path), tmesh)

    print(f"Exported: {recon_path}")
    ##########
    
    ##### CUSTOM VISUALIZATION #####
    plot_path = get_unique_path(recon_path.parent / "stage_post_register.png")
    
    plot_and_save_stage(
        tmesh, 
        ref_mesh, 
        "Stage: Post-Register Function", 
        str(plot_path)
    )

    print(f"Saved plot: {plot_path}")
    ##########

    if isinstance(tmesh, o3d.geometry.TriangleMesh):
        tmesh.compute_vertex_normals()
    elif not tmesh.has_normals():
        tmesh.estimate_normals()
    return T, tmesh