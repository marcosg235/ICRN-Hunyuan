"""Makes each run_*_test.py runnable from any interpreter by re-executing itself
under the correct per-model conda environment.

Env layout expected (override with the ME470_AI_MODELS_ENVS environment variable):
    D:\\ME470_AI_Models\\envs\\<env_name>\\python.exe
"""
import os
import sys
import subprocess

DEFAULT_ENVS_ROOT = os.environ.get("ME470_AI_MODELS_ENVS", r"D:\ME470_AI_Models\envs")

# The C: drive on this machine is at ~97% capacity (only ~37GB free, with an
# existing 43GB Hugging Face cache already on it) -- downloading more
# multi-GB checkpoints there risks filling the system drive. Default new
# downloads to the much roomier D: drive instead. Override with
# ME470_HF_CACHE if you want them somewhere else.
DEFAULT_HF_CACHE = os.environ.get("ME470_HF_CACHE", r"D:\ME470_AI_Models\hf_cache")


def _redirect_hf_cache() -> None:
    os.environ.setdefault("HF_HOME", DEFAULT_HF_CACHE)
    os.environ.setdefault("HUGGINGFACE_HUB_CACHE", os.path.join(DEFAULT_HF_CACHE, "hub"))


def ensure_env(env_name: str) -> None:
    """Re-exec the current script under envs/<env_name>/python.exe if not already there."""
    _redirect_hf_cache()  # set before any relaunch so the child process inherits it
    target_python = os.path.join(DEFAULT_ENVS_ROOT, env_name, "python.exe")

    if not os.path.exists(target_python):
        print(
            f"[WARN] Expected conda env python not found at '{target_python}'. "
            f"Continuing with the current interpreter ({sys.executable}); "
            f"imports for '{env_name}' will likely fail. "
            f"Set the ME470_AI_MODELS_ENVS environment variable if your envs live elsewhere."
        )
        return

    current = os.path.realpath(sys.executable).lower()
    target = os.path.realpath(target_python).lower()
    if current == target:
        return

    print(f"[INFO] Relaunching under the '{env_name}' environment: {target_python}")
    result = subprocess.run([target_python, os.path.abspath(sys.argv[0])] + sys.argv[1:])
    sys.exit(result.returncode)
