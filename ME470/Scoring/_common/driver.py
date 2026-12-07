"""Shared per-image orchestration loop used by all five run_*_test.py scripts.

Each script only has to supply a `produce_glb(image_path, dest_glb, log_path)`
callable that runs its model and writes a .glb to dest_glb. This module handles:
the dated Output/<Model>_<timestamp>/ folder, background removal (the model is
handed `<stem>_nobg.png`, an RGBA cutout, not the raw photo -- see
background.py), labeled input/reconstruction images, the orbiting side-by-side
comparison.mp4, and hyperparameters.txt.
"""
from __future__ import annotations  # 3dtopia-xl's env runs Python 3.9; defers `X | None` evaluation

import time
from datetime import datetime
from pathlib import Path
from typing import Callable

import cv2

from . import background, io_utils, mesh_preview
from .hyperparams import write_hyperparams_txt
from .video import ComparisonVideoBuilder

ProduceGlbFn = Callable[[Path, Path, Path], "tuple[bool, str]"]


def run_pipeline(
    model_name: str,
    input_dir,
    output_root,
    hyperparams: dict,
    produce_glb: ProduceGlbFn,
    orbit_frames: int = 24,
    orbit_elev: float = 20.0,
    fps: int = 12,
    limit: int | None = None,
    orientation: str = "gltf",
    bg_model: str | None = "u2net",
) -> Path:
    """orientation: key of mesh_preview.ORIENTATIONS naming the model's export
    axes, so the preview is upright and frame 0 faces the way the photo did.
    bg_model=None skips background removal: produce_glb gets the raw photo
    (for results made outside this harness, e.g. import_hunyuan3d31_web.py)."""
    start_dt = datetime.now()
    started_at = start_dt.isoformat(timespec="seconds")
    images = io_utils.list_input_images(input_dir)
    if limit:
        images = images[:limit]

    run_dir = io_utils.make_run_dir(output_root, model_name)
    print(f"[{model_name}] Output directory: {run_dir}")
    video = ComparisonVideoBuilder(run_dir / "comparison.mp4", fps=fps)

    per_image_rows = []

    for idx, image_path in enumerate(images, start=1):
        stem = image_path.stem
        image_out_dir = run_dir / stem
        image_out_dir.mkdir(parents=True, exist_ok=True)

        io_utils.save_labeled_copy(
            image_path,
            image_out_dir / "input_labeled.png",
            f"INPUT: {image_path.name}",
            model_name,
        )
        input_bgr = cv2.imread(str(image_path), cv2.IMREAD_COLOR)
        input_panels = [(input_bgr, f"INPUT: {image_path.name}")]

        glb_path = image_out_dir / "reconstruction.glb"
        log_path = image_out_dir / "model_log.txt"

        print(f"[{model_name}] ({idx}/{len(images)}) processing {image_path.name} ...")
        t0 = time.time()
        try:
            if bg_model is None:
                success, note = produce_glb(image_path, glb_path, log_path)
            else:
                nobg_path = background.remove_background(
                    image_path, image_out_dir / f"{stem}_nobg.png", model_name=bg_model
                )
                input_panels.append((background.flatten_on_white(nobg_path), "MODEL INPUT (bg removed)"))
                success, note = produce_glb(nobg_path, glb_path, log_path)
        except Exception as exc:  # keep one bad image from killing the whole run
            success, note = False, f"exception: {exc}"
        elapsed = round(time.time() - t0, 1)

        if success and glb_path.exists():
            try:
                frames = mesh_preview.render_orbit_frames(
                    glb_path, n_frames=orbit_frames, elev=orbit_elev, orientation=orientation
                )
                io_utils.save_labeled_array(
                    frames[0],
                    image_out_dir / "reconstruction_labeled.png",
                    f"RECONSTRUCTION: {model_name}",
                    stem,
                )
                video.add_segment(input_panels, frames, f"RECON: {model_name}")
                per_image_rows.append({"image": image_path.name, "status": "OK", "seconds": elapsed, "note": note})
                print(f"[{model_name}]   -> OK ({elapsed}s)")
            except Exception as exc:
                video.add_failure_segment(input_panels, f"preview render failed: {exc}")
                per_image_rows.append(
                    {"image": image_path.name, "status": "PREVIEW_RENDER_FAILED", "seconds": elapsed, "note": str(exc)}
                )
                print(f"[{model_name}]   -> mesh OK but preview render failed: {exc}")
        else:
            video.add_failure_segment(input_panels, note)
            per_image_rows.append({"image": image_path.name, "status": "FAILED", "seconds": elapsed, "note": note})
            print(f"[{model_name}]   -> FAILED ({elapsed}s): {note[:300]}")

    video.close()
    end_dt = datetime.now()
    finished_at = end_dt.isoformat(timespec="seconds")

    if bg_model is None:
        bg_section = {"applied": "no -- the model received the raw photo"}
    else:
        bg_section = {
            "rembg_model": bg_model,
            "method": "locate subject on <=1024px copy, re-segment full-res crop (+25% margin), keep main blobs",
            "output": "<stem>_nobg.png, RGBA 1024x1024, 10% transparent border",
        }
    hyperparams = {"Background removal (this harness, applied before the model)": bg_section, **hyperparams}
    for section, params in hyperparams.items():
        if section.startswith("Comparison preview/video"):
            params["mesh_orientation"] = orientation
            params["orbit_start"] = "front (same side as the input photo)"

    write_hyperparams_txt(
        run_dir / "hyperparameters.txt",
        model_name=model_name,
        run_dir=run_dir,
        started_at=started_at,
        finished_at=finished_at,
        total_runtime=str(end_dt - start_dt),
        hyperparams=hyperparams,
        env_info=io_utils.gather_env_info(),
        per_image_rows=per_image_rows,
    )

    n_ok = sum(1 for r in per_image_rows if r["status"] == "OK")
    print(f"[{model_name}] Done: {n_ok}/{len(per_image_rows)} images reconstructed. Output: {run_dir}")
    return run_dir
