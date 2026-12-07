#!/usr/bin/env python3
"""
plot_elevation_curves.py

Calculates and plots optical elevation decay for Z-axis 3D printer bed motion
using joint (z_cam, R) coordinate configurations.

Displays marker intersection angles in a transposed side table (Markers as rows, Configs as columns).
"""

import argparse
import numpy as np
import matplotlib.pyplot as plt


def parse_pair(pair_str: str):
    """Parses a 'z_cam,R' string into a tuple of floats (z_cam, R)."""
    try:
        z_c, r = map(float, pair_str.split(','))
        return z_c, r
    except ValueError:
        raise argparse.ArgumentTypeError(
            f"Invalid pair format '{pair_str}'. Must be formatted as 'z_cam,R' (e.g., '50,200')."
        )


def parse_args():
    parser = argparse.ArgumentParser(
        description="Calculate optical elevation curves with transposed side table marker readouts."
    )
    parser.add_argument(
        "--pairs", "-p",
        type=parse_pair,
        nargs="+",
        default=[(0.0, 167.0), (20.0, 180.0), (50.0, 200.0), (100.0, 250.0)],
        help="List of joint (z_cam, R) pairs formatted as z_cam,R (default: 0,167 20,180 50,200 100,250)."
    )
    parser.add_argument(
        "--stroke", "-z0",
        type=float,
        default=215.0,
        help="Total downward bed travel/stroke in mm (default: 215.0)."
    )
    parser.add_argument(
        "--cam-aim",
        type=float,
        default=None,
        help="Fixed camera tilt angle (degrees) from horizontal. "
             "If omitted, automatically centers on the middle of the first valid trajectory."
    )
    parser.add_argument(
        "--markers", "-m",
        type=float,
        nargs="+",
        default=[0.0, 50.0, 100.0, 150.0, 215.0],
        help="Discrete dropped bed distances (mm) to annotate in side table (default: 0 50 100 150 215)."
    )
    parser.add_argument(
        "--vfov",
        type=float,
        default=52.2,
        help="Camera Vertical Field of View in degrees (default: 52.2)."
    )
    parser.add_argument(
        "--safety-margin",
        type=float,
        default=10.0,
        help="Angular safety buffer (degrees) inside top and bottom frame edges (default: 10.0)."
    )
    parser.add_argument(
        "--output", "-o",
        type=str,
        default="elevation_curves_table_transposed.png",
        help="Filename to save output plot (default: elevation_curves_table_transposed.png)."
    )
    parser.add_argument(
        "--no-show",
        action="store_true",
        help="Do not display interactive plot window (batch/headless mode)."
    )
    return parser.parse_args()


def generate_elevation_curves(
    pairs_list: list,
    stroke_mm: float,
    cam_aim_deg: float,
    target_drop_markers: list,
    vfov_deg: float,
    safety_margin_deg: float,
    num_points: int = 200,
    output_path: str = "elevation_curves_table.png",
    show_plot: bool = True
):
    z_bed = np.linspace(0.0, -stroke_mm, num_points)
    half_vfov = vfov_deg / 2.0
    usable_vfov = vfov_deg - safety_margin_deg

    # Create figure with 2 subplots side-by-side: left for plot (70%), right for table (30%)
    fig, (ax_plot, ax_table) = plt.subplots(
        1, 2, figsize=(11, 6), gridspec_kw={'width_ratios': [2.3, 1]}
    )

    drop_targets = np.array([-d for d in target_drop_markers if 0.0 <= d <= stroke_mm])

    print("=" * 120)
    print(f"{'z_cam (mm)':>10} | {'R (mm)':>8} | {'Start θ (z=0)':>14} | {'End θ (z=-215)':>14} | {'Sweep Δθ':>10} | {'Optimum Aim':>12} | {'Feasible?':>11} | {'In Frame?':>11}")
    print("-" * 120)

    effective_aim_for_band = None
    
    # Store calculated target angles per pair: matrix of shape (num_pairs, num_markers)
    pair_angle_matrix = []

    for z_cam, R_mm in pairs_list:
        # Allow negative z_c; feasibility is strictly whether bed collision or total angle sweep fits
        is_feasible = True

        # 2. Ray trajectory calculation: theta(z) = arctan((z_cam - z_bed) / R)
        delta_z = z_cam - z_bed
        theta_deg = np.degrees(np.arctan2(delta_z, R_mm))

        theta_start = theta_deg[0]   # Angle at Layer 1 (z_bed = 0)
        theta_end = theta_deg[-1]    # Angle at maximum drop (z_bed = -stroke_mm)
        sweep = abs(theta_end - theta_start)

        # 3. Camera optical aim (phi_cam)
        effective_aim = cam_aim_deg if cam_aim_deg is not None else (theta_start + theta_end) / 2.0
        
        if effective_aim_for_band is None:
            effective_aim_for_band = effective_aim

        # 4. Usable frame boundaries
        safe_top = effective_aim + half_vfov - safety_margin_deg
        #safe_bot = effective_aim - half_vfov + safety_margin_deg
        safe_bot = effective_aim - half_vfov

        min_theta = min(theta_start, theta_end)
        max_theta = max(theta_start, theta_end)
        fits_in_frame = (min_theta >= safe_bot) and (max_theta <= safe_top) and is_feasible

        feas_str = "YES" if is_feasible else "NO"
        frame_str = "YES" if fits_in_frame else "NO"

        print(f"{z_cam:10.1f} | {R_mm:8.1f} | {theta_start:13.1f}° | {theta_end:13.1f}° | {sweep:9.1f}° | {effective_aim:11.1f}° | {feas_str:>11} | {frame_str:>11}")

        # Plot line style formatting
        if not is_feasible:
            line_style = ':'
            color_alpha = 0.4
            label_text = f"zc = {z_cam:.0f}mm, R = {R_mm:.0f}mm (INFEASIBLE)"
        elif fits_in_frame:
            line_style = '-'
            color_alpha = 1.0
            label_text = f"zc = {z_cam:.0f}mm, R = {R_mm:.0f}mm (Δθ: {sweep:.1f}°)"
        else:
            line_style = '--'
            color_alpha = 0.8
            label_text = f"zc = {z_cam:.0f}mm, R = {R_mm:.0f}mm (Exceeds Window)"

        line = ax_plot.plot(
            theta_deg,
            -z_bed,  # Plot drop distance as positive down on Y axis
            linestyle=line_style,
            linewidth=2,
            alpha=color_alpha,
            label=label_text
        )
        line_color = line[0].get_color()

        # Target marker intersections (scatter dots on plot)
        delta_z_targets = z_cam - drop_targets
        theta_targets_deg = np.degrees(np.arctan2(delta_z_targets, R_mm))

        ax_plot.scatter(theta_targets_deg, -drop_targets, color=line_color, s=28, alpha=color_alpha, zorder=4)

        # Append row of marker angles for this pair
        pair_angle_matrix.append(theta_targets_deg)

    # Green shaded band for usable sensor window
    band_aim = cam_aim_deg if cam_aim_deg is not None else effective_aim_for_band
    if band_aim is not None:
        safe_top_band = band_aim + half_vfov - safety_margin_deg
        #safe_bot_band = band_aim - half_vfov + safety_margin_deg
        safe_bot_band = band_aim - half_vfov
        
        ax_plot.axvspan(
            safe_bot_band,
            safe_top_band,
            color='green',
            alpha=0.15,
            label=f"Usable Window [{safe_bot_band:.1f}°, {safe_top_band:.1f}°]"
        )
        '''
        ax_plot.axvline(
            band_aim,
            color='green',
            linestyle='--',
            alpha=0.6,
            label=f"Optical Axis ({band_aim:.1f}°)"
        )'''

    print("=" * 120)

    # Gridlines for dropped height markers on main plot
    for drop_marker in target_drop_markers:
        ax_plot.axhline(drop_marker, color='gray', linestyle=':', alpha=0.5, linewidth=0.9)

    aim_status_desc = f"Camera Aim = {cam_aim_deg}°" if cam_aim_deg is not None else "Auto-Centered Aim"
    ax_plot.set_title(
        f"3D Printer Bed Drop Distance vs. Optical Elevation Angle θ(z)\n"
        f"Model Height = {stroke_mm} mm | VFOV = {vfov_deg}° | {aim_status_desc}",
        fontsize=14
    )
    ax_plot.set_xlabel("Elevation Angle θ(z) (degrees relative to horizontal)", fontsize=14)
    ax_plot.set_ylabel("Bed Drop Distance (mm)", fontsize=14)
    ax_plot.set_ylim(stroke_mm + 5, -5)  # 0 mm drop (start) at top, 215 mm drop at bottom
    ax_plot.grid(True, linestyle='--', alpha=0.5)
    ax_plot.legend(loc="upper center", bbox_to_anchor=(0.5, -0.12), ncol=2, fontsize=10)

    # Build Transposed Side Table (Markers as Rows, Config Pairs as Columns)
    ax_table.axis('off')

    # Column headers: Configuration pairs
    table_headers = ["Drop (mm)"] + [f"zc:{zc:.0f}, R:{r:.0f}" for zc, r in pairs_list]

    # Transpose data matrix: iterate through markers first
    transposed_rows = []
    for idx, d in enumerate(target_drop_markers):
        marker_label = f"{d:.0f} mm"
        angles_for_this_marker = [f"{pair_angle_matrix[p_idx][idx]:.1f}°" for p_idx in range(len(pairs_list))]
        transposed_rows.append([marker_label] + angles_for_this_marker)

    side_table = ax_table.table(
        cellText=transposed_rows,
        colLabels=table_headers,
        cellLoc='center',
        loc='center'
    )

    side_table.auto_set_font_size(False)
    side_table.set_fontsize(8.5)
    side_table.scale(1.1, 1.8)

    # Style header row and alternating rows
    for (row, col), cell in side_table.get_celld().items():
        if row == 0:
            cell.set_text_props(weight='bold', color='white')
            cell.set_facecolor('#2c3e50')
        else:
            cell.set_facecolor('#f8f9fa' if row % 2 == 0 else '#ffffff')

    ax_table.set_title("Elevation Angle θ(z) at Markers", fontsize=11, pad=20, weight='bold')

    plt.tight_layout()
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"[+] Output figure with transposed side table successfully saved to: {output_path}")

    if show_plot:
        plt.show()


if __name__ == "__main__":
    args = parse_args()
    generate_elevation_curves(
        pairs_list=args.pairs,
        stroke_mm=args.stroke,
        cam_aim_deg=args.cam_aim,
        target_drop_markers=args.markers,
        vfov_deg=args.vfov,
        safety_margin_deg=args.safety_margin,
        output_path=args.output,
        show_plot=not args.no_show
    )