#!/usr/bin/env python3
"""
plot_elevation_curves.py

Calculates and plots the optical elevation angle decay as a 3D printer bed 
lowers along the vertical Z-axis away from a stationary, fixed camera mount.
"""

import argparse
import numpy as np
import matplotlib.pyplot as plt


def parse_args():
    parser = argparse.ArgumentParser(
        description="Calculate and plot optical camera elevation curves for Z-axis bed motion."
    )
    parser.add_argument(
        "--radius", "-r",
        type=float,
        default=167.0,
        help="Horizontal distance (mm) from bed centroid to camera lens center (default: 167.0)."
    )
    parser.add_argument(
        "--z-total", "-z0",
        type=float,
        default=215.0,
        help="Total vertical bed stroke/travel in mm (default: 215.0)."
    )
    parser.add_argument(
        "--angles", "-a",
        type=float,
        nargs="+",
        default=[55.0, 60.0, 65.0, 70.0, 75.0],
        help="List of initial elevation angles in degrees at 100%% print drop (default: 55 60 65 70 75)."
    )
    parser.add_argument(
        "--markers", "-m",
        type=float,
        nargs="+",
        default=[0.0, 50.0, 100.0, 150.0, 215.0],
        help="Discrete Z heights (mm) to annotate on curves (default: 0 50 100 150 215)."
    )
    parser.add_argument(
        "--vfov",
        type=float,
        default=52.2,
        help="Camera Vertical Field of View in degrees (default: 52.2 for MX Brio 90° dFOV)."
    )
    parser.add_argument(
        "--safety-margin",
        type=float,
        default=10.0,
        help="Reserved angular safety buffer for rear build plate edge visibility (default: 10.0)."
    )
    parser.add_argument(
        "--output", "-o",
        type=str,
        default="inverted_elevation_curves.png",
        help="Filename to save the generated plot (default: inverted_elevation_curves.png)."
    )
    parser.add_argument(
        "--no-show",
        action="store_true",
        help="Do not display interactive GUI window (headless/batch mode)."
    )
    return parser.parse_args()


def generate_inverted_elevation_curves(
    R_mm: float,
    z0_mm: float,
    initial_angles_deg: list,
    target_z_markers: list,
    vfov_deg: float,
    safety_margin_deg: float,
    num_points: int = 200,
    output_path: str = "inverted_elevation_curves.png",
    show_plot: bool = True
):
    """
    Computes trajectory angles and renders the inverted Z-axis vs. Elevation plot.
    """
    z_vals = np.linspace(0.0, z0_mm, num_points)
    half_vfov = vfov_deg / 2.0
    usable_half_vfov = half_vfov - safety_margin_deg

    plt.figure(figsize=(11, 7))

    # Filter markers within valid print range
    z_targets = np.array([z for z in target_z_markers if 0.0 <= z <= z0_mm])

    print("=" * 80)
    print(f"{'Initial θ₀':>10} | {'Layer 1 θ':>10} | {'Angular Sweep':>14} | {'Centroid In FOV?':>16} | {'Safe Margin Met?':>16}")
    print("-" * 80)

    for theta_0 in initial_angles_deg:
        theta_0_rad = np.radians(theta_0)

        # Core Geometric Equation: theta(z) = arctan(tan(theta_0) - (z0 - z) / R)
        tan_theta_z = np.tan(theta_0_rad) - ((z0_mm - z_vals) / R_mm)
        theta_z_deg = np.degrees(np.arctan(tan_theta_z))

        # Sweep from 100% height (z = z0) down to Layer 1 (z = 0)
        sweep = theta_0 - theta_z_deg[0]
        in_safe_fov = sweep <= usable_half_vfov
        in_raw_fov = sweep <= half_vfov

        safe_status_str = "YES" if in_safe_fov else "NO"
        raw_status_str = "YES" if in_raw_fov else "NO"

        print(f"{theta_0:9.1f}° | {theta_z_deg[0]:9.1f}° | {sweep:13.1f}° | {raw_status_str:>16} | {safe_status_str:>16}")

        # Line style indicates FOV clipping status
        line_style = '-' if in_safe_fov else ('--' if in_raw_fov else ':')
        line = plt.plot(
            theta_z_deg,
            z_vals,
            linestyle=line_style,
            linewidth=2,
            label=f"θ₀ = {theta_0:.0f}° (Δθ: {sweep:.1f}°)"
        )
        line_color = line[0].get_color()

        # Compute and plot discrete point intersections
        tan_theta_targets = np.tan(theta_0_rad) - ((z0_mm - z_targets) / R_mm)
        theta_targets_deg = np.degrees(np.arctan(tan_theta_targets))

        plt.scatter(theta_targets_deg, z_targets, color=line_color, s=28, zorder=4)

        for z_pt, th_pt in zip(z_targets, theta_targets_deg):
            plt.annotate(
                f"{th_pt:.1f}°",
                (th_pt, z_pt),
                textcoords="offset points",
                xytext=(6, -3),
                fontsize=8,
                color=line_color,
                weight='bold'
            )

    print("=" * 80)

    # Reference dotted gridlines for target heights
    for z_marker in z_targets:
        plt.axhline(z_marker, color='gray', linestyle=':', alpha=0.6, linewidth=0.9)

    plt.title(
        f"Inverted Print Height z vs. Elevation Angle θ(z)\n"
        f"Fixed Parameters: R = {R_mm} mm, z₀ = {z0_mm} mm, MX Brio VFOV = {vfov_deg}°",
        fontsize=12
    )
    plt.xlabel("Elevation Angle θ(z) (°)", fontsize=11)
    plt.ylabel("Print Height z (mm)", fontsize=11)
    plt.xlim(left=0)

    # Invert vertical axis: z0 (100% completion) at top, 0 mm (layer 1) at bottom
    plt.ylim(z0_mm + 5, -5)

    plt.grid(True, linestyle='--', alpha=0.5)
    plt.legend(loc="upper center", bbox_to_anchor=(0.5, -0.15), ncol=3)
    plt.tight_layout()

    plt.savefig(output_path, dpi=300)
    print(f"[+] Output figure successfully saved to: {output_path}")

    if show_plot:
        plt.show()


if __name__ == "__main__":
    args = parse_args()
    generate_inverted_elevation_curves(
        R_mm=args.radius,
        z0_mm=args.z_total,
        initial_angles_deg=args.angles,
        target_z_markers=args.markers,
        vfov_deg=args.vfov,
        safety_margin_deg=args.safety_margin,
        output_path=args.output,
        show_plot=not args.no_show
    )