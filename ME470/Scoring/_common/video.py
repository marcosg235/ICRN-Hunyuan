"""Builds the run-level comparison.mp4: the input photo and the background-removed
image the model actually received, side by side with an orbiting render of the
reconstruction, one segment per input image, concatenated in order.
"""
from __future__ import annotations  # 3dtopia-xl's env runs Python 3.9
from pathlib import Path

import cv2
import numpy as np


def _fit_square(img_bgr: np.ndarray, size: int) -> np.ndarray:
    h, w = img_bgr.shape[:2]
    scale = size / max(h, w)
    resized = cv2.resize(img_bgr, (max(1, int(w * scale)), max(1, int(h * scale))), interpolation=cv2.INTER_AREA)
    canvas = np.full((size, size, 3), 255, dtype=np.uint8)
    rh, rw = resized.shape[:2]
    y0 = (size - rh) // 2
    x0 = (size - rw) // 2
    canvas[y0 : y0 + rh, x0 : x0 + rw] = resized
    return canvas


def _label_bar(img_bgr: np.ndarray, text: str, bar_h: int = 34) -> np.ndarray:
    w = img_bgr.shape[1]
    bar = np.zeros((bar_h, w, 3), dtype=np.uint8)
    cv2.putText(bar, text, (8, int(bar_h * 0.7)), cv2.FONT_HERSHEY_SIMPLEX, 0.55, (255, 255, 255), 1, cv2.LINE_AA)
    return np.vstack([bar, img_bgr])


class ComparisonVideoBuilder:
    def __init__(self, out_path, fps: int = 12, panel_size: int = 512):
        self.out_path = str(out_path)
        self.fps = fps
        self.panel_size = panel_size
        self._writer = None

    def _ensure_writer(self, w: int, h: int) -> None:
        if self._writer is None:
            Path(self.out_path).parent.mkdir(parents=True, exist_ok=True)
            fourcc = cv2.VideoWriter_fourcc(*"mp4v")
            self._writer = cv2.VideoWriter(self.out_path, fourcc, self.fps, (w, h))

    def _input_panels(self, input_panels: list[tuple[np.ndarray, str]]) -> list[np.ndarray]:
        return [_label_bar(_fit_square(img, self.panel_size), label) for img, label in input_panels]

    def add_segment(self, input_panels: list[tuple[np.ndarray, str]], recon_frames_rgb: list[np.ndarray], recon_label: str) -> None:
        """input_panels: (BGR image, label) pairs shown left of the orbiting reconstruction."""
        fixed = self._input_panels(input_panels)
        for frame_rgb in recon_frames_rgb:
            frame_bgr = cv2.cvtColor(frame_rgb, cv2.COLOR_RGB2BGR)
            recon_panel = _label_bar(_fit_square(frame_bgr, self.panel_size), recon_label)
            canvas = np.hstack(fixed + [recon_panel])
            self._ensure_writer(canvas.shape[1], canvas.shape[0])
            self._writer.write(canvas)

    def add_failure_segment(self, input_panels: list[tuple[np.ndarray, str]], error_text: str, hold_seconds: float = 2.0) -> None:
        fixed = self._input_panels(input_panels)
        blank = np.full((self.panel_size, self.panel_size, 3), 40, dtype=np.uint8)
        blank = _label_bar(blank, "RECONSTRUCTION FAILED")
        cv2.putText(
            blank,
            (error_text or "")[:48],
            (10, self.panel_size - 20),
            cv2.FONT_HERSHEY_SIMPLEX,
            0.5,
            (0, 0, 255),
            1,
            cv2.LINE_AA,
        )
        canvas = np.hstack(fixed + [blank])
        self._ensure_writer(canvas.shape[1], canvas.shape[0])
        for _ in range(max(1, int(self.fps * hold_seconds))):
            self._writer.write(canvas)

    def close(self) -> None:
        if self._writer is not None:
            self._writer.release()
            self._writer = None
