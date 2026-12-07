"""
Standalone analysis script for evaluating reconstruction metrics across setups.
Extracts setup identifiers, writes formatted statistical summaries directly to a TXT file,
and generates side-by-side box plots (2x2 grid) with synchronized setup colors.
"""

import os
import argparse
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns


def generate_setup_comparison(
    csv_path: str = "_logs/consolidated_scoring_metrics.csv",
    output_image: str = "_logs/error_comparison.png",
    output_txt: str = "_logs/statistical_summary.txt",
    show_plot: bool = False,
    print_terminal: bool = False
) -> pd.DataFrame:
    """
    Loads reconstruction error metrics, extracts setup numbers,
    exports statistical summaries to a text file, and saves 2x2 comparison plots.
    """
    if not os.path.exists(csv_path):
        raise FileNotFoundError(f"Input file not found: {csv_path}")

    # Ensure output directories exist if subfolders like _logs/ are specified
    for out_file in [output_image, output_txt]:
        out_dir = os.path.dirname(out_file)
        if out_dir:
            os.makedirs(out_dir, exist_ok=True)

    # 1. Load data
    df = pd.read_csv(csv_path)

    # 2. Extract setup number from filename
    df['Setup'] = df['Reconstruction_File'].str.extract(r'_(\d+)_recon\.stl')

    if df['Setup'].isna().all():
        df['Setup'] = df['Reconstruction_File'].str.extract(r'_(\d+)\.stl')

    df = df.dropna(subset=['Setup']).copy()
    df['Setup'] = pd.to_numeric(df['Setup'], errors='coerce').astype(int)
    df = df.sort_values('Setup')

    # 3. Compute Statistical Summaries (Matched to consolidated CSV log headers)
    metrics = [
        'Inlier_MAE_95_Microns',
        'Inlier_DFT_95_Microns',
        'Global_MAE_Microns',
        'Global_DFT_Microns'
    ]
    
    stats_dict = {}
    for metric in metrics:
        if metric in df.columns:
            stats_dict[metric] = df.groupby('Setup')[metric].agg(
                ['count', 'mean', 'std', 'min', 'median', 'max']
            ).round(2)
        else:
            print(f"[Warning] Column '{metric}' not found in CSV. Available columns: {list(df.columns)}")

    # 4. Format and Write Summary to TXT File
    summary_lines = []
    for metric, stat_df in stats_dict.items():
        summary_lines.extend([
            "=" * 68,
            f" Statistical Summary for {metric} (by Setup)",
            "=" * 68,
            stat_df.to_string(),
            ""
        ])
    summary_lines.append("=" * 68)
    summary_text = "\n".join(summary_lines)

    with open(output_txt, "w", encoding="utf-8") as f:
        f.write(summary_text)
    print(f"[✓] Statistical summary saved to: {output_txt}")

    if print_terminal:
        print(summary_text)

    # 5. Synchronized Color Palette
    unique_setups = sorted(df['Setup'].unique())
    base_palette = sns.color_palette("husl", n_colors=len(unique_setups))
    setup_palette = {setup: base_palette[i] for i, setup in enumerate(unique_setups)}

    # 6. Visual Styling & Plotting (2x2 Grid with shared row axes)
    sns.set_theme(style="whitegrid", font="sans-serif")
    fig, axes = plt.subplots(2, 2, figsize=(16, 12), sharex=False, sharey='row')

    box_kwargs = dict(
        hue='Setup',
        palette=setup_palette,
        dodge=False,
        legend=False,
        boxprops=dict(alpha=0.85, edgecolor='#2c3e50', linewidth=1.2),
        whiskerprops=dict(color='#2c3e50', linewidth=1.2),
        capprops=dict(color='#2c3e50', linewidth=1.2),
        medianprops=dict(color='#111111', linewidth=1.8),
        flierprops=dict(marker='o', markersize=6, alpha=0.6, markerfacecolor='red')
    )

    # Plot 1: Inlier MAE 95th (Top Left)
    if 'Inlier_MAE_95_Microns' in df.columns:
        sns.boxplot(data=df, x='Setup', y='Inlier_MAE_95_Microns', ax=axes[0, 0], **box_kwargs)
    axes[0, 0].set_title('Inlier MAE (95th Percentile)\n(Lower is Better)', fontsize=12, fontweight='bold', pad=10)
    axes[0, 0].set_xlabel('Setup Number', fontsize=11, fontweight='bold', labelpad=8)
    axes[0, 0].set_ylabel('Mean Absolute Error (μm)', fontsize=11, fontweight='bold')
    axes[0, 0].tick_params(labelsize=10)

    # Plot 2: Global MAE (Top Right)
    if 'Global_MAE_Microns' in df.columns:
        sns.boxplot(data=df, x='Setup', y='Global_MAE_Microns', ax=axes[0, 1], **box_kwargs)
    axes[0, 1].set_title('Global MAE (Full Mesh)\n(Lower is Better)', fontsize=12, fontweight='bold', pad=10)
    axes[0, 1].set_xlabel('Setup Number', fontsize=11, fontweight='bold', labelpad=8)
    axes[0, 1].set_ylabel('')  # Removed to avoid redundancy with shared y-axis
    axes[0, 1].tick_params(labelsize=10)

    # Plot 3: Inlier DFT 95th (Bottom Left)
    if 'Inlier_DFT_95_Microns' in df.columns:
        sns.boxplot(data=df, x='Setup', y='Inlier_DFT_95_Microns', ax=axes[1, 0], **box_kwargs)
    axes[1, 0].set_title('Inlier Surface DFT (95th Percentile)\n(Closer to 0 is Better)', fontsize=12, fontweight='bold', pad=10)
    axes[1, 0].set_xlabel('Setup Number', fontsize=11, fontweight='bold', labelpad=8)
    axes[1, 0].set_ylabel('Distance From Truth (μm)', fontsize=11, fontweight='bold')
    axes[1, 0].axhline(0, color='#e74c3c', linestyle='--', linewidth=1.5, alpha=0.8, label='Zero Deviation')
    axes[1, 0].legend(loc='upper right', frameon=True)
    axes[1, 0].tick_params(labelsize=10)

    # Plot 4: Global DFT (Bottom Right)
    if 'Global_DFT_Microns' in df.columns:
        sns.boxplot(data=df, x='Setup', y='Global_DFT_Microns', ax=axes[1, 1], **box_kwargs)
    axes[1, 1].set_title('Global Surface DFT (Full Mesh)\n(Closer to 0 is Better)', fontsize=12, fontweight='bold', pad=10)
    axes[1, 1].set_xlabel('Setup Number', fontsize=11, fontweight='bold', labelpad=8)
    axes[1, 1].set_ylabel('')  # Removed to avoid redundancy with shared y-axis
    axes[1, 1].axhline(0, color='#e74c3c', linestyle='--', linewidth=1.5, alpha=0.8, label='Zero Deviation')
    axes[1, 1].legend(loc='upper right', frameon=True)
    axes[1, 1].tick_params(labelsize=10)

    plt.tight_layout(pad=3.0, h_pad=3.0, w_pad=3.0)
    plt.savefig(output_image, dpi=300, bbox_inches='tight')
    print(f"[✓] Figure saved successfully to: {output_image}")

    if show_plot:
        plt.show()

    return df


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description="Analyze and plot 3D reconstruction scoring metrics across setups.")
    parser.add_argument(
        '--input', '-i',
        default='_logs/consolidated_scoring_metrics.csv',
        help='Path to consolidated_scoring_metrics.csv (default: _logs/consolidated_scoring_metrics.csv)'
    )
    parser.add_argument(
        '--output', '-o',
        default='_logs/error_comparison.png',
        help='Filename for saved plot image (default: _logs/error_comparison.png)'
    )
    parser.add_argument(
        '--txt', '-t',
        default='_logs/statistical_summary.txt',
        help='Path to output text file for statistical summary (default: _logs/statistical_summary.txt)'
    )
    parser.add_argument(
        '--show',
        action='store_true',
        help='Display interactive window plot (default is headless off)'
    )
    parser.add_argument(
        '--print-terminal',
        action='store_true',
        help='Also echo the table to the terminal in addition to saving the TXT file'
    )

    args = parser.parse_args()

    try:
        generate_setup_comparison(
            csv_path=args.input,
            output_image=args.output,
            output_txt=args.txt,
            show_plot=args.show,
            print_terminal=args.print_terminal
        )
    except Exception as e:
        print(f"[Error] {e}")