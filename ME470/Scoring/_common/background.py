"""Background removal applied by the harness before any model sees an image.

The subject in these photos is small (a few percent of a 3072x4080 frame) in a
busy classroom scene. rembg runs its network at ~320px, so segmenting the full
frame in one pass gives a coarse, blocky edge around such a small object. This
does it in two passes instead:
  1. segment a downscaled copy of the whole frame just to *locate* the subject
     (largest foreground blob);
  2. crop the full-resolution photo around that blob and segment the crop, so
     the network sees the subject at high resolution.
The result is an RGBA PNG, tightly cropped, centered on a square canvas with a
transparent border.

Every model accepts that RGBA directly: TripoSR, 3DTopia-XL and CraftsMan3D
skip their own rembg call when the input already has transparency, LGM
flattens it onto white before its own (now trivial) rembg pass, and
DreamGaussian's input is built from it by `recenter_square` below instead of
by its process.py.
"""
from pathlib import Path

import cv2
import numpy as np
from PIL import Image, ImageOps

_SESSIONS = {}


def _session(model_name: str):
    if model_name not in _SESSIONS:
        import rembg

        _SESSIONS[model_name] = rembg.new_session(model_name)
    return _SESSIONS[model_name]


def _alpha(img: Image.Image, model_name: str) -> np.ndarray:
    import rembg

    return np.array(rembg.remove(img, session=_session(model_name)).convert("RGBA"))[..., 3]


def _keep_main_blobs(alpha: np.ndarray, min_frac: float = 0.05) -> np.ndarray:
    """Zeroes every foreground blob smaller than min_frac of the largest one
    (stray bits of chairs/people/table texture), keeping the soft edge alpha of
    the blobs that survive."""
    n, labels, stats, _ = cv2.connectedComponentsWithStats((alpha > 127).astype(np.uint8), connectivity=8)
    if n <= 1:
        return alpha
    areas = stats[1:, cv2.CC_STAT_AREA]
    keep_ids = 1 + np.flatnonzero(areas >= min_frac * areas.max())
    keep = np.isin(labels, keep_ids)
    # Grow the hard mask slightly so the soft anti-aliased edge isn't clipped.
    keep = cv2.dilate(keep.astype(np.uint8), np.ones((5, 5), np.uint8)).astype(bool)
    return np.where(keep, alpha, 0).astype(np.uint8)


def _bbox(mask: np.ndarray):
    ys, xs = np.where(mask)
    if len(xs) == 0:
        return None
    return xs.min(), ys.min(), xs.max() + 1, ys.max() + 1


def recenter_square(rgba: np.ndarray, size: int, border_ratio: float) -> np.ndarray:
    """Crops RGBA to its foreground and centers it on a transparent size x size
    canvas, the longer side filling (1 - border_ratio) of it."""
    box = _bbox(rgba[..., 3] > 0)
    if box is None:
        raise ValueError("background removal left no foreground pixels")
    x0, y0, x1, y1 = box
    crop = rgba[y0:y1, x0:x1]
    h, w = crop.shape[:2]
    scale = size * (1.0 - border_ratio) / max(h, w)
    nw, nh = max(1, round(w * scale)), max(1, round(h * scale))
    interp = cv2.INTER_AREA if scale < 1 else cv2.INTER_CUBIC
    resized = cv2.resize(crop, (nw, nh), interpolation=interp)
    canvas = np.zeros((size, size, 4), dtype=np.uint8)
    oy, ox = (size - nh) // 2, (size - nw) // 2
    canvas[oy : oy + nh, ox : ox + nw] = resized
    return canvas


def remove_background(
    src_path,
    dest_path,
    model_name: str = "u2net",
    out_size: int = 1024,
    border_ratio: float = 0.1,
    locate_max_dim: int = 1024,
    crop_margin: float = 0.25,
) -> Path:
    """Writes a background-removed, recentered square RGBA PNG to dest_path."""
    img = ImageOps.exif_transpose(Image.open(src_path)).convert("RGB")
    W, H = img.size

    # Pass 1: locate the subject on a downscaled copy of the whole frame.
    s = min(1.0, locate_max_dim / max(W, H))
    small = img.resize((max(1, round(W * s)), max(1, round(H * s))), Image.LANCZOS) if s < 1 else img
    coarse = _keep_main_blobs(_alpha(small, model_name), min_frac=1.0)  # the single largest blob
    box = _bbox(coarse > 127)
    if box is None:
        raise ValueError(f"rembg ({model_name}) found no foreground in {src_path}")

    # Pass 2: re-segment a full-resolution crop around it (plus margin).
    x0, y0, x1, y1 = (v / s for v in box)
    mx, my = (x1 - x0) * crop_margin, (y1 - y0) * crop_margin
    cx0, cy0 = max(0, int(x0 - mx)), max(0, int(y0 - my))
    cx1, cy1 = min(W, int(np.ceil(x1 + mx))), min(H, int(np.ceil(y1 + my)))
    crop = img.crop((cx0, cy0, cx1, cy1))
    alpha = _keep_main_blobs(_alpha(crop, model_name))

    rgba = np.dstack([np.array(crop), alpha])
    out = recenter_square(rgba, out_size, border_ratio)
    dest_path = Path(dest_path)
    dest_path.parent.mkdir(parents=True, exist_ok=True)
    Image.fromarray(out, "RGBA").save(dest_path)
    return dest_path


def crop_to_subject(
    src_path,
    dest_path,
    model_name: str = "u2net",
    margin: float = 0.1,
    locate_max_dim: int = 1024,
    quality: int = 95,
) -> Path:
    """Writes the original photo (background kept) cropped to the subject's
    bounding box plus `margin` of its size on each side, as a JPEG."""
    img = ImageOps.exif_transpose(Image.open(src_path)).convert("RGB")
    W, H = img.size
    s = min(1.0, locate_max_dim / max(W, H))
    small = img.resize((max(1, round(W * s)), max(1, round(H * s))), Image.LANCZOS) if s < 1 else img
    box = _bbox(_keep_main_blobs(_alpha(small, model_name), min_frac=1.0) > 127)
    if box is None:
        raise ValueError(f"rembg ({model_name}) found no foreground in {src_path}")
    x0, y0, x1, y1 = (v / s for v in box)
    mx, my = (x1 - x0) * margin, (y1 - y0) * margin
    crop = img.crop((max(0, int(x0 - mx)), max(0, int(y0 - my)),
                     min(W, int(np.ceil(x1 + mx))), min(H, int(np.ceil(y1 + my)))))
    dest_path = Path(dest_path)
    dest_path.parent.mkdir(parents=True, exist_ok=True)
    crop.save(dest_path, quality=quality)
    return dest_path


def flatten_on_white(rgba_path) -> np.ndarray:
    """Loads an RGBA PNG composited onto white, as BGR (for cv2/video panels)."""
    rgba = np.array(Image.open(rgba_path).convert("RGBA")).astype(np.float32) / 255.0
    rgb = rgba[..., :3] * rgba[..., 3:4] + (1.0 - rgba[..., 3:4])
    return cv2.cvtColor((rgb * 255).round().astype(np.uint8), cv2.COLOR_RGB2BGR)
