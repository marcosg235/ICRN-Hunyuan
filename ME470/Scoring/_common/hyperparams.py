"""Writes the run's hyperparameters.txt report."""
from pathlib import Path


def write_hyperparams_txt(
    path,
    model_name: str,
    run_dir,
    started_at: str,
    finished_at: str,
    total_runtime: str,
    hyperparams: dict,
    env_info: dict,
    per_image_rows: list[dict],
) -> None:
    lines = []
    lines.append(f"Model: {model_name}")
    lines.append(f"Run started:  {started_at}")
    lines.append(f"Run finished: {finished_at}")
    lines.append(f"Total run time: {total_runtime}")
    lines.append(f"Output directory: {run_dir}")
    lines.append("")

    lines.append("=== Environment ===")
    for k, v in env_info.items():
        lines.append(f"{k}: {v}")
    lines.append("")

    lines.append("=== Hyperparameters ===")
    for section, params in hyperparams.items():
        lines.append(f"[{section}]")
        for k, v in params.items():
            lines.append(f"  {k} = {v}")
        lines.append("")

    lines.append("=== Per-image results ===")
    for row in per_image_rows:
        note = f"  {row['note']}" if row.get("note") else ""
        lines.append(f"- {row['image']}: {row['status']}  ({row.get('seconds', '?')}s){note}")

    Path(path).write_text("\n".join(lines) + "\n", encoding="utf-8")
