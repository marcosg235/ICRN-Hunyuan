import shutil
from pathlib import Path

target_folders = [
    "_aligned",
    "_aligned_stls",
    "_isolated_images",
    "_logs",
    "_recon_stls",
    "_synth_views"
]

# Prompt the user and normalize the input to lowercase
confirm = input(f"Are you sure you want to empty {len(target_folders)} reconstruction folders? (y/n): ").strip().lower()

if confirm in ['y', 'yes']:
    for folder in target_folders:
        dir_path = Path(folder)
        if dir_path.exists():
            shutil.rmtree(dir_path)
        dir_path.mkdir(parents=True, exist_ok=True)
    print("Folders reset successfully.")
else:
    print("Operation cancelled. No files were deleted.")