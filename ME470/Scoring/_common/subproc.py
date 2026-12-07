"""Runs a vendored model's own CLI script as a subprocess and logs its output.

Every model repo (TripoSR, LGM, dreamgaussian, 3DTopia-XL) ships its own
argparse/tyro/OmegaConf CLI entry point. Shelling out to those scripts -- rather
than importing their modules, which parse sys.argv / build CUDA contexts at
import time -- keeps this harness from having to re-implement each model's
internals, and keeps one image's failure from taking down the whole run.
"""
from __future__ import annotations  # 3dtopia-xl's env runs Python 3.9; defers `X | None` evaluation

import os
import subprocess
from pathlib import Path


def run_step(cmd: list[str], cwd, log_path, extra_env: dict | None = None) -> tuple[bool, str]:
    """Runs `cmd` with cwd=cwd, appends a labeled transcript to log_path.

    Returns (success, tail_of_output) where tail_of_output is the last ~2000
    characters of combined stdout+stderr (for embedding a short failure note).
    """
    env = os.environ.copy()
    env.setdefault("KMP_DUPLICATE_LIB_OK", "TRUE")  # common MKL/OpenMP duplicate-lib crash on Windows conda stacks
    env.setdefault("PYTHONIOENCODING", "utf-8")
    if extra_env:
        env.update(extra_env)

    result = subprocess.run(
        cmd,
        cwd=str(cwd),
        env=env,
        capture_output=True,
        text=True,
        errors="replace",
    )
    combined = (result.stdout or "") + "\n" + (result.stderr or "")

    log_path = Path(log_path)
    log_path.parent.mkdir(parents=True, exist_ok=True)
    with open(log_path, "a", encoding="utf-8") as f:
        f.write(f"\n$ {' '.join(cmd)}\n(cwd={cwd})\n")
        f.write(combined)
        f.write(f"\n[exit code: {result.returncode}]\n")

    success = result.returncode == 0
    tail = combined.strip()[-2000:]
    return success, tail
