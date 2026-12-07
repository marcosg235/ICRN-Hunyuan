"""Shared filesystem / labeling helpers used by every run_*_test.py script."""
import platform
import sys
from datetime import datetime
from pathlib import Path

import cv2
import numpy as np

IMAGE_EXTS = {".jpg", ".jpeg", ".png", ".bmp", ".webp", ".tif", ".tiff"}


def list_input_images(input_dir) -> list[Path]:
    input_dir = Path(input_dir)
    if not input_dir.is_dir():
        raise FileNotFoundError(f"Input image folder not found: {input_dir}")
    images = sorted(
        p for p in input_dir.iterdir() if p.is_file() and p.suffix.lower() in IMAGE_EXTS
    )
    if not images:
        raise FileNotFoundError(f"No images with extensions {sorted(IMAGE_EXTS)} found in {input_dir}")
    return images


def make_run_dir(output_root, model_name: str) -> Path:
    output_root = Path(output_root)
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    run_dir = output_root / f"{model_name}_{timestamp}"
    run_dir.mkdir(parents=True, exist_ok=False)
    return run_dir


def label_image(img_bgr: np.ndarray, title: str, subtitle: str = "", bar_frac: float = 0.12) -> np.ndarray:
    """Adds a black title bar (with optional subtitle line) to the top of an image."""
    h, w = img_bgr.shape[:2]
    bar_h = max(36, int(h * bar_frac))
    bar = np.zeros((bar_h, w, 3), dtype=np.uint8)

    font = cv2.FONT_HERSHEY_SIMPLEX
    title_scale = max(0.4, min(1.0, w / 900))
    sub_scale = title_scale * 0.7

    cv2.putText(bar, title, (8, int(bar_h * 0.45)), font, title_scale, (255, 255, 255), 1, cv2.LINE_AA)
    if subtitle:
        cv2.putText(bar, subtitle, (8, int(bar_h * 0.85)), font, sub_scale, (180, 220, 180), 1, cv2.LINE_AA)

    return np.vstack([bar, img_bgr])


def save_labeled_copy(src_path, dest_path, title: str, subtitle: str = "", max_dim: int = 768) -> None:
    img = cv2.imread(str(src_path), cv2.IMREAD_COLOR)
    if img is None:
        raise ValueError(f"Could not read image: {src_path}")
    h, w = img.shape[:2]
    scale = max_dim / max(h, w)
    if scale < 1.0:
        img = cv2.resize(img, (int(w * scale), int(h * scale)), interpolation=cv2.INTER_AREA)
    labeled = label_image(img, title, subtitle)
    Path(dest_path).parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(dest_path), labeled)


def save_labeled_array(img_rgb: np.ndarray, dest_path, title: str, subtitle: str = "") -> None:
    img_bgr = cv2.cvtColor(img_rgb, cv2.COLOR_RGB2BGR)
    labeled = label_image(img_bgr, title, subtitle)
    Path(dest_path).parent.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(dest_path), labeled)


def gather_env_info() -> dict:
    info = {
        "python_executable": sys.executable,
        "platform": platform.platform(),
    }
    try:
        import torch

        info["torch_version"] = torch.__version__
        info["cuda_available"] = torch.cuda.is_available()
        if torch.cuda.is_available():
            info["gpu_name"] = torch.cuda.get_device_name(0)
    except Exception as exc:  # pragma: no cover - best effort diagnostics
        info["torch_version"] = f"<unavailable: {exc}>"
    return info
