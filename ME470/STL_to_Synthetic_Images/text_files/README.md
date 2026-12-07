# STL &rarr; Synthetic Multi-View Images

> **Where the files are now:** the renderer lives in [`../Scripts/`](../Scripts/README.md)
> and STLs in `../STLs/` (git-ignored). Run the commands below from `Hossein/Scripts/`,
> with the paths as shown.

This folder shows how to take a single STL mesh and render it from many
angles around a virtual sphere, producing synthetic training/analysis
images -- **without needing Blender or any GPU renderer**. It's a pure
NumPy/OpenCV software rasterizer (`synthetic_map_generator.py`), so it runs
anywhere Python does.

For every camera angle it outputs **three passes**:

| Pass | What it shows |
|---|---|
| `normal/` | Surface normal direction encoded as RGB (great for shape-detail ML input) |
| `depth/` | Normalized depth map (near = bright, far = dark) |
| `grayscale/` | Flat-shaded render with dark boundary lines -- looks like a CAD/technical illustration, not a lit photo |

The camera always frames the object so it fills the image without clipping,
regardless of the object's shape or the current viewing angle. Background is
white on every pass (matching a Blender alpha-composite onto white).

The `grayscale` pass is deliberately flat-shaded (a near-uniform gray fill,
like a Blender emission material rather than a lit/shadowed surface) with
**dark boundary lines** drawn from the mesh's actual silhouette and crease
edges -- the same edge *types* Blender's Freestyle line-marking uses
(`select_silhouette`/`select_crease`), not a screen-space pixel heuristic:

1. **Silhouette**: a mesh edge whose two adjacent faces are one front-facing
   and one back-facing from the current camera. Recomputed every view.
2. **Crease**: a mesh edge whose two adjacent faces meet at a sharp dihedral
   angle (`CREASE_ANGLE_DEG`). Same for every view.

Each candidate edge is then depth-tested against the rendered surface (only
edges on the currently-visible side of the mesh get drawn -- simple hidden-
line removal) and drawn as an actual vector line segment
(`cv2.line(..., cv2.LINE_AA)`), not painted pixel-by-pixel. That's what makes
the lines stay thin and clean even where the object's geometry is dense or
seen at a steep angle (e.g. gear teeth viewed nearly edge-on) -- an earlier
depth-gradient-based version of this could misread narrow gaps as one solid
edge blob; this geometric approach doesn't have that failure mode.
`normal`/`depth` stay untouched, raw geometry buffers, same as a Blender AOV
would. Rendering is done at 2x resolution and downsampled (`SUPERSAMPLE`) for
extra anti-aliasing on top of that.

Line color/sensitivity are the `EDGE_GRAY` / `EDGE_THICKNESS` /
`CREASE_ANGLE_DEG` constants near the top of `synthetic_map_generator.py` (not
CLI flags, to match how the script already handles other tunables like
`FOV_DEGREES`).

---

## 1. Environment

The script needs `trimesh`, `opencv-python`, and `numpy`. **Use a Python
environment where `numpy<2` or a NumPy-2-compatible `trimesh` (>=4.x) is
installed** -- the default `/home/hkabir2/.venv` here has `trimesh==3.21.7`
pinned against NumPy 2.x, which breaks with:

```
AttributeError: `ptp` was removed from the ndarray class in NumPy 2.0.
```

The `hunyuan_env` conda environment on this server already has a compatible
pairing (`trimesh 4.9.0` + `numpy 2.3.5`) and is what was used to generate
the original example images:

```bash
conda activate hunyuan_env
# or, without activating:
/home/hkabir2/miniconda3/envs/hunyuan_env/bin/python synthetic_map_generator.py ...
```

If you're setting up your own environment from scratch:
```bash
pip install "trimesh>=4.0" opencv-python numpy
```

## 2. Render Sprocket.stl

From `Hossein/Scripts/`:

```bash
python synthetic_map_generator.py \
  --input-stl ../STLs/Sprocket.stl \
  --output-dir ../STL_to_Synthetic_Images/Sprocket_synthetic_views \
  --az-start 0   --az-end 355 --az-step 45 \
  --el-start -90 --el-end 90  --el-step 30 \
  --width 1024 --height 1024 \
  --workers 8
```

- `--az-step`/`--el-step` control the camera grid: azimuth (compass angle
  around the object, 0-360°) and polar/elevation (height angle, -90°=
  straight below, 0°=equator, +90°=straight above).
- **45°/30° steps produce 42 viewpoints** (8 azimuths x 5 non-pole
  elevations + 2 pole views) -- landing in the ~40-60 image range this
  folder's example uses. Each viewpoint gets all 3 passes, so
  `Sprocket_synthetic_views/` ends up with **42 x 3 = 126 PNGs total** (42 in
  each of `normal/`, `depth/`, `grayscale/`).
- Want more or fewer viewpoints? Smaller steps = more images:

  | az-step | el-step | viewpoints |
  |---|---|---|
  | 60° | 45° | ~26 |
  | 45° | 30° | **42** (this example) |
  | 30° | 30° | ~62 |
  | 15° | 15° | 266 (the script's own default -- a LOT of images) |

- `--workers` sets how many CPU cores render in parallel. Default is all
  available cores; lower it if you're sharing the machine.

### Boundary lines (grayscale pass)

Set via constants near the top of `synthetic_map_generator.py`:

| Constant | Default | What it does |
|---|---|---|
| `EDGE_GRAY` | `0.08` | The line color, `0.0`=black, `1.0`=white. Near-black by default. |
| `EDGE_THICKNESS` | `1` | Line thickness in px, at the (supersampled) render resolution. |
| `CREASE_ANGLE_DEG` | `25.0` | Dihedral angle above which a mesh edge counts as a crease and gets drawn. Lower = more edges (picks up gentler curves too); higher = only sharp corners. |
| `SUPERSAMPLE` | `2` | Render at this x resolution, then downsample. Higher = extra anti-aliasing, slower render. |

To turn edges off entirely, comment out the `draw_feature_edges(...)` call in
`render_single_view`.

## 3. Output layout

```
Sprocket_synthetic_views/
    normal/      Sprocket_normal_polar_000_azim_000.png   …
    depth/       Sprocket_depth_polar_000_azim_000.png    …
    grayscale/   Sprocket_grayscale_polar_000_azim_000.png …
```

Filenames encode the exact camera angle: `polar_<elevation>_azim_<azimuth>`,
zero-padded and sign-preserving (e.g. `polar_-030_azim_135`). The output
folder is git-ignored (hundreds of PNGs per model), so run the command above to
regenerate it.

## 4. Batch mode (multiple STLs)

The same script can process a whole folder of STLs named `model_<N>.stl`
instead of just one file -- swap `--input-stl` for `--input-dir` (see the
script's own `--help` / docstring for the full batch-mode options, including
`--model-start`/`--model-end` for range-limiting and `--skip-if-complete` for
safely resuming an interrupted batch run). That mode is overkill for a
single part like `Sprocket.stl`, but it's there if a later project needs to
render many models the same way.

## Files

| File | What it is |
|---|---|
| `../STLs/Sprocket.stl` | The input mesh (git-ignored) |
| `../Scripts/synthetic_map_generator.py` | The renderer (originally from `/home/hkabir2/hand_reconstruction/synthetic_map_generator.py`) |
| `Sprocket_synthetic_views/` | Output of the command above: 42 viewpoints x 3 passes = 126 images (git-ignored) |
| `environment.yml` | A minimal conda environment for the renderer alone |
| `README.md` | This file |
