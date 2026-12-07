"""Model-agnostic mesh preview renderer.

Every model environment has trimesh + matplotlib + scipy in common (confirmed
across all five conda envs) but NOT a consistent GPU rendering stack
(pyrender/nvdiffrast are not uniformly installed/importable). Rendering
turntable frames with matplotlib's Poly3DCollection avoids needing an
OpenGL/EGL context, so this works identically regardless of which model
produced the .glb.

Two things keep the preview reading as a solid surface rather than a point
cloud:
  * Meshes are decimated by vertex clustering (every face kept, just coarser)
    instead of randomly subsampling faces -- the reconstructions have 50k-1M
    faces, and drawing a random 15k of them left isolated slivers with gaps
    between them.
  * Faces are shaded by a headlight (brightness from the angle between the face
    normal and the view direction), so shape is visible even on meshes with
    flat or missing color.

Orientation: matplotlib's 3D axes are Z-up. Each model exports in its own
convention (glTF Y-up, TripoSR's native Z-up, ...), so callers pass an
`orientation` rotation that maps the model's frame into the canonical preview
frame used here: +Z up, and the side of the object that faced the camera in
the input photo pointing toward -Y. Frame 0 of every orbit looks from -Y, i.e.
from the same side the input photo was taken from.
"""
import numpy as np
import trimesh
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d.art3d import Poly3DCollection


# matplotlib view_init azimuth that puts the camera on the -Y side (canonical front).
FRONT_AZIM = -90.0

# Rotations from each export convention into the canonical preview frame
# (+Z up, input-photo-facing side toward -Y).
ORIENTATIONS = {
    # glTF standard: +Y up, front faces +Z.
    "gltf": np.array([[1, 0, 0], [0, 0, -1], [0, 1, 0]], dtype=float),
    # glTF +Y up but front faces -Z: Stable Fast 3D (its export rotation leaves
    # the input view on the -Z side; verified by silhouette match vs. the photos).
    "gltf_front_neg_z": np.array([[-1, 0, 0], [0, 0, 1], [0, 1, 0]], dtype=float),
    # TripoSR's native frame (run.py exports it as-is): +Z up, front faces +X
    # (its input/render camera sits at azimuth 0 = +X, see tsr.utils.get_spherical_cameras).
    "z_up_front_x": np.array([[0, 1, 0], [-1, 0, 0], [0, 0, 1]], dtype=float),
    # Already +Z up with the front toward -Y.
    "identity": np.eye(3),
}


def load_mesh(path) -> trimesh.Trimesh:
    loaded = trimesh.load(str(path), force="scene")
    if isinstance(loaded, trimesh.Scene):
        # dump() applies each node's scene-graph transform, which a plain
        # loaded.geometry.values() would silently drop.
        geoms = [g for g in loaded.dump() if isinstance(g, trimesh.Trimesh)]
        if not geoms:
            raise ValueError(f"No triangle mesh geometry found in {path}")
        return trimesh.util.concatenate(geoms) if len(geoms) > 1 else geoms[0]
    return loaded


_GLTF_COMPONENT = {5120: np.int8, 5121: np.uint8, 5122: np.int16, 5123: np.uint16, 5125: np.uint32, 5126: np.float32}
_GLTF_WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}


def _glb_vertex_color_mesh(path):
    """Reads a .glb's POSITION/indices/COLOR_0 directly, or returns None.

    trimesh discards per-vertex COLOR_0 whenever the primitive also references
    a material (it builds an untextured TextureVisuals instead) -- which is how
    Unique3D exports. Minimal GLB parsing, enough for single-node exports;
    node transforms are not applied, so only used when trimesh found no color.
    """
    import json
    import struct

    data = open(path, "rb").read()
    if data[:4] != b"glTF":
        return None
    json_len = struct.unpack_from("<I", data, 12)[0]
    doc = json.loads(data[20:20 + json_len])
    bin_start = 20 + json_len + 8
    blob = data[bin_start:]

    def accessor(i):
        a = doc["accessors"][i]
        bv = doc["bufferViews"][a["bufferView"]]
        dt = np.dtype(_GLTF_COMPONENT[a["componentType"]])
        width = _GLTF_WIDTH[a["type"]]
        start = bv.get("byteOffset", 0) + a.get("byteOffset", 0)
        stride = bv.get("byteStride", 0) or dt.itemsize * width
        raw = np.frombuffer(blob, dtype=np.uint8, count=stride * (a["count"] - 1) + dt.itemsize * width, offset=start)
        rows = np.lib.stride_tricks.as_strided(raw, shape=(a["count"], dt.itemsize * width), strides=(stride, 1))
        arr = np.ascontiguousarray(rows).view(dt).reshape(a["count"], width)
        if a.get("normalized") and dt.kind in "iu":
            arr = arr.astype(np.float32) / np.iinfo(dt).max
        return arr

    verts, faces, cols, base = [], [], [], 0
    for mesh in doc.get("meshes", []):
        for prim in mesh.get("primitives", []):
            attrs = prim.get("attributes", {})
            if "COLOR_0" not in attrs or "indices" not in prim or prim.get("mode", 4) != 4:
                return None
            v = accessor(attrs["POSITION"]).astype(np.float64)
            c = accessor(attrs["COLOR_0"])[:, :3].astype(np.float32)
            if c.max() > 1.0:  # unnormalized integer colors
                c = c / 255.0
            # The glTF spec defines COLOR_0 as linear; the renderer works in sRGB.
            c = np.where(c <= 0.0031308, 12.92 * c, 1.055 * np.power(np.clip(c, 0, 1), 1 / 2.4) - 0.055)
            verts.append(v)
            cols.append(c)
            faces.append(accessor(prim["indices"]).reshape(-1, 3).astype(np.int64) + base)
            base += len(v)
    if not verts:
        return None
    mesh = trimesh.Trimesh(vertices=np.vstack(verts), faces=np.vstack(faces), process=False)
    mesh.visual = trimesh.visual.ColorVisuals(mesh=mesh, vertex_colors=(np.vstack(cols) * 255).clip(0, 255).astype(np.uint8))
    return mesh


def _face_colors(mesh: trimesh.Trimesh):
    """Per-face RGB in [0, 1], or None if the mesh carries no color at all."""
    colors = None
    try:
        visual = mesh.visual
        if visual.kind == "texture":
            # to_color() samples the texture at each vertex's UV, but returns a
            # ColorVisuals detached from the mesh, so its .face_colors raises
            # (it needs .mesh.faces). Average the vertex colors per face here.
            vc = np.asarray(visual.to_color().vertex_colors)
            if vc.ndim == 2 and len(vc) == len(mesh.vertices):
                colors = vc[:, :3][mesh.faces].mean(axis=1)
        elif visual.kind in ("vertex", "face"):
            colors = np.asarray(visual.face_colors)[:, :3]
    except Exception:
        colors = None

    if colors is None or len(colors) != len(mesh.faces):
        return None
    return colors.astype(np.float32) / 255.0


def _height_colors(vertices, faces) -> np.ndarray:
    """Fallback for geometry-only meshes (e.g. CraftsMan3D): a bottom-to-top
    gradient, deliberately synthetic-looking so it isn't mistaken for a texture
    the model predicted."""
    z = vertices[faces][:, :, 2].mean(axis=1)
    t = (z - z.min()) / max(float(np.ptp(z)), 1e-9)
    return matplotlib.colormaps["viridis"](0.15 + 0.7 * t)[:, :3].astype(np.float32)


def _cluster_decimate(vertices, faces, colors, target_faces: int):
    """Vertex-clustering decimation: snap vertices to a voxel grid, merge each
    cell into its mean position, and drop faces that collapse. Coarsens the
    mesh uniformly without leaving holes, and needs only numpy."""
    if len(faces) <= target_faces:
        return vertices, faces, colors

    vmin = vertices.min(axis=0)
    extent = max(float((vertices.max(axis=0) - vmin).max()), 1e-9)
    for res in (384, 256, 192, 160, 128, 96, 64, 48, 32):
        cell = np.floor((vertices - vmin) / extent * (res - 1e-6)).astype(np.int64)
        key = (cell[:, 0] * (res + 1) + cell[:, 1]) * (res + 1) + cell[:, 2]
        uniq, inv = np.unique(key, return_inverse=True)
        inv = inv.reshape(-1)
        f = inv[faces]
        keep = (f[:, 0] != f[:, 1]) & (f[:, 1] != f[:, 2]) & (f[:, 0] != f[:, 2])
        f, c = f[keep], colors[keep]
        # Two faces that collapse onto the same three cells are duplicates.
        _, first = np.unique(np.sort(f, axis=1), axis=0, return_index=True)
        f, c = f[first], c[first]
        if len(f) <= target_faces:
            break

    counts = np.bincount(inv, minlength=len(uniq)).astype(float)
    new_v = np.zeros((len(uniq), 3))
    np.add.at(new_v, inv, vertices)
    new_v /= counts[:, None]
    return new_v, f, c


def _drop_small_components(vertices, faces, colors, min_frac: float = 0.05):
    # Marching-cubes extraction (TripoSR, dreamgaussian, ...) commonly leaves
    # tiny disconnected "confetti" fragments far from the main body. Left in,
    # they blow up the bounding box used for camera framing and shrink the
    # actual subject to a speck. Pieces with at least `min_frac` of the largest
    # piece's faces are kept, so a genuinely multi-part object isn't truncated.
    # This only affects the *preview* render -- the saved .glb keeps everything.
    n = len(vertices)
    edges = np.concatenate([faces[:, [0, 1]], faces[:, [1, 2]]])
    graph = coo_matrix((np.ones(len(edges)), (edges[:, 0], edges[:, 1])), shape=(n, n))
    n_comp, labels = connected_components(graph, directed=False)
    if n_comp <= 1:
        return vertices, faces, colors
    face_label = labels[faces[:, 0]]
    sizes = np.bincount(face_label, minlength=n_comp)
    keep = sizes[face_label] >= min_frac * sizes.max()
    return vertices, faces[keep], colors[keep]


def prepare_mesh(mesh_path, orientation=None, max_faces: int = 40000):
    """Loads, orients, decimates and cleans a mesh for preview rendering.

    Returns (vertices, faces, face_colors) in the canonical preview frame.
    """
    mesh = load_mesh(mesh_path)
    colors = _face_colors(mesh)
    if colors is None and str(mesh_path).lower().endswith(".glb"):
        try:
            direct = _glb_vertex_color_mesh(mesh_path)
        except Exception:
            direct = None
        if direct is not None:
            mesh, colors = direct, _face_colors(direct)
    vertices = np.asarray(mesh.vertices, dtype=float)
    faces = np.asarray(mesh.faces, dtype=np.int64)

    rot = ORIENTATIONS["gltf"] if orientation is None else ORIENTATIONS.get(orientation, orientation)
    vertices = vertices @ np.asarray(rot, dtype=float).T
    if colors is None:
        colors = _height_colors(vertices, faces)

    vertices, faces, colors = _cluster_decimate(vertices, faces, colors, max_faces)
    vertices, faces, colors = _drop_small_components(vertices, faces, colors)
    return vertices, faces, colors


def _view_dir(azim: float, elev: float) -> np.ndarray:
    """Unit vector from the scene toward a matplotlib camera at (azim, elev)."""
    a, e = np.radians(azim), np.radians(elev)
    return np.array([np.cos(e) * np.cos(a), np.cos(e) * np.sin(a), np.sin(e)])


def _render_frame(vertices, faces, colors, normals, azim, elev, size) -> np.ndarray:
    fig = plt.figure(figsize=(size / 100, size / 100), dpi=100)
    ax = fig.add_subplot(111, projection="3d")
    fig.patch.set_facecolor("white")
    ax.set_facecolor("white")

    # Two-sided headlight: generated meshes often have inconsistent winding,
    # so use |n . v| rather than trusting normals to point outward.
    shade = 0.35 + 0.65 * np.abs(normals @ _view_dir(azim, elev))
    shaded = np.clip(colors * shade[:, None], 0.0, 1.0)

    coll = Poly3DCollection(vertices[faces], facecolors=shaded, edgecolors="none", linewidths=0)
    ax.add_collection3d(coll)

    lo, hi = vertices.min(axis=0), vertices.max(axis=0)
    center = (lo + hi) / 2.0
    half_extent = max((hi - lo).max() / 2.0 * 1.05, 1e-6)
    ax.set_xlim(center[0] - half_extent, center[0] + half_extent)
    ax.set_ylim(center[1] - half_extent, center[1] + half_extent)
    ax.set_zlim(center[2] - half_extent, center[2] + half_extent)
    try:
        # matplotlib pads 3D axes generously; zoom in so the subject fills the
        # frame (still leaves room for a square footprint's diagonal mid-orbit).
        ax.set_box_aspect((1, 1, 1), zoom=1.35)
    except Exception:
        pass
    try:
        ax.set_proj_type("persp", focal_length=1.5)
    except Exception:
        pass
    ax.view_init(elev=elev, azim=azim)
    ax.axis("off")
    fig.subplots_adjust(left=0, right=1, top=1, bottom=0)

    fig.canvas.draw()
    buf = np.asarray(fig.canvas.buffer_rgba())[:, :, :3].copy()
    plt.close(fig)
    return buf


def _normals(vertices, faces) -> np.ndarray:
    n = np.cross(vertices[faces[:, 1]] - vertices[faces[:, 0]], vertices[faces[:, 2]] - vertices[faces[:, 0]])
    return n / np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-12)


def render_orbit_frames(
    mesh_path, n_frames: int = 24, size: int = 512, elev: float = 20.0, orientation=None
) -> list[np.ndarray]:
    """Returns RGB uint8 frames orbiting the mesh 360 degrees in azimuth, starting
    from the front (the side the input photo was taken from)."""
    vertices, faces, colors = prepare_mesh(mesh_path, orientation)
    normals = _normals(vertices, faces)
    return [
        _render_frame(vertices, faces, colors, normals, FRONT_AZIM + 360.0 * i / n_frames, elev, size)
        for i in range(n_frames)
    ]


def render_snapshot(mesh_path, size: int = 512, elev: float = 20.0, azim: float = FRONT_AZIM, orientation=None) -> np.ndarray:
    vertices, faces, colors = prepare_mesh(mesh_path, orientation)
    return _render_frame(vertices, faces, colors, _normals(vertices, faces), azim, elev, size)
