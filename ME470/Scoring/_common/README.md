# _common -- code shared by every model test

The `run_<model>_test.py` scripts in the parent folder only know how to run their own
model. Everything else -- environments, background removal, the output folder, previews,
videos, the hyperparameter report -- comes from here, so every model's results look the
same.

| File | What it does |
|---|---|
| `env_launch.py` | `ensure_env("<env>")` re-runs the calling script with `D:\ME470_AI_Models\envs\<env>\python.exe` if it isn't already running there, and points the Hugging Face cache at `D:\ME470_AI_Models\hf_cache`. Override with `ME470_AI_MODELS_ENVS` / `ME470_HF_CACHE`. |
| `driver.py` | The per-image loop. A test script supplies `produce_glb(image_path, dest_glb, log_path)`; the driver makes `Output/<Model>_<timestamp>/`, removes each photo's background, calls the model, saves the labeled images, and writes `comparison.mp4` and `hyperparameters.txt`. A failed image is reported and skipped. |
| `background.py` | Two-pass rembg cutout: find the part on a downscaled frame, then segment a full-resolution crop around it, so the small part keeps a sharp edge. Outputs an RGBA cutout centered on a square canvas. Also used by `remove_backgrounds.py`. |
| `subproc.py` | Runs a model repo's own CLI (`run.py`, `infer.py`, ...) as a subprocess and logs its output, so one crash doesn't take the whole run down. |
| `mesh_preview.py` | Renders turntable frames of any `.glb` with matplotlib (no OpenGL needed, so it works in every env). Meshes are simplified by vertex clustering so the preview reads as a solid surface. |
| `video.py` | Builds `comparison.mp4`: each photo and its cutout beside an orbiting render of the reconstruction, one segment per photo. |
| `io_utils.py` | Folder, file-naming and image-labeling helpers. |
| `hyperparams.py` | Writes `hyperparameters.txt` for a run. |
| `msvc_cuda_env.py` | Sets up the MSVC + CUDA 11.8 toolchain for packages that compile a CUDA extension at import time (LGM's `kiui.gridencoder`). |

`voxel_error_map.py` and `hunyuan31_web_vs_parents.py` use only `env_launch.py` from here;
their rendering and scoring code is self-contained.
