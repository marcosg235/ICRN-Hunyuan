"""Reproduces the MSVC + CUDA 11.8 toolchain environment that LGM/build_ext.bat
sets up, for cases where a package (kiui.gridencoder) JIT-compiles a CUDA
extension via torch.utils.cpp_extension.load() at *import* time instead of
being pre-built. torch's cpp_extension needs CUDA_HOME plus cl.exe/link.exe
already on PATH (it does no MSVC auto-detection of its own), so vcvars64.bat
has to run first -- see the detailed comments in LGM/build_ext.bat for why
each of these specific paths/flags is needed on this machine.
"""
import subprocess
from pathlib import Path

VCVARS64 = r"C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"


def _vcvars_env() -> dict:
    """Runs vcvars64.bat in a throwaway cmd.exe and captures the resulting env."""
    proc = subprocess.run(
        f'call "{VCVARS64}" >nul && set',
        shell=True,
        capture_output=True,
        text=True,
        errors="replace",
    )
    env = {}
    for line in proc.stdout.splitlines():
        if "=" in line:
            k, _, v = line.partition("=")
            env[k] = v
    return env


REPO_ROOT = Path(__file__).resolve().parent.parent.parent
MSVC_COMPAT_SHIM = REPO_ROOT / "build_tools" / "msvc_compat_shim"


def cuda_jit_build_env(conda_env_dir) -> dict:
    """Extra env vars needed to JIT-compile a CUDA extension inside one of these
    per-model conda envs (same recipe as LGM/build_ext.bat and
    dreamgaussian/build_ext.bat, just parameterized by env directory)."""
    conda_env_dir = str(Path(conda_env_dir))
    env = _vcvars_env()

    env["PATH"] = (
        f"{conda_env_dir};{conda_env_dir}\\Scripts;{conda_env_dir}\\Library\\bin;"
        f"{conda_env_dir}\\nvvm\\bin;"
        r"C:\Program Files (x86)\Microsoft Visual Studio\Installer;"
        + env.get("PATH", "")
    )
    env["CUDA_HOME"] = f"{conda_env_dir}\\Library"
    env["CUDA_PATH"] = f"{conda_env_dir}\\Library"
    env["DISTUTILS_USE_SDK"] = "1"
    env["INCLUDE"] = (
        env.get("INCLUDE", "")
        + f";{conda_env_dir}\\Library\\include\\targets\\x64"
        + f";{conda_env_dir}\\Library\\include\\targets\\x64\\cccl"
        + f";{MSVC_COMPAT_SHIM}"
    )
    env["LIB"] = (
        env.get("LIB", "")
        + f";{conda_env_dir}\\Library\\lib;{conda_env_dir}\\Library\\lib\\x64;{conda_env_dir}\\Lib\\x64"
    )
    env["NVCC_APPEND_FLAGS"] = (
        "-Xcompiler /Zc:preprocessor -DCCCL_IGNORE_DEPRECATED_CUDA_BELOW_12 "
        "-allow-unsupported-compiler -Xcompiler /D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"
    )
    return env
