import argparse
import cv2
import numpy as np

def measure_object(image_path="images/object_capture.png", 
                   matrix_path="homography_matrix.npy", 
                   background_mode="white_paper", 
                   k_height=0.15,
                   ymin=800, ymax=1600, 
                   xmin=1500, xmax=3200,
                   show_ticks=True,
                   save_debug_grid=False):
    """
    Measures object dimensions, estimates height and surface normals, 
    and overlays a dedicated line with label for the longest continuous edge.
    """
    img = cv2.imread(image_path)
    H = np.load(matrix_path)

    if img is None:
        raise FileNotFoundError(f"Image not found at {image_path}. Check path.")

    h_full, w_full = img.shape[:2]

    ymin = max(0, min(ymin, h_full))
    ymax = max(0, min(ymax, h_full))
    xmin = max(0, min(xmin, w_full))
    xmax = max(0, min(xmax, w_full))

    cropped_img = img[ymin:ymax, xmin:xmax]

    gray = cv2.cvtColor(cropped_img, cv2.COLOR_BGR2GRAY)
    blurred = cv2.GaussianBlur(gray, (5, 5), 0)

    if background_mode == "white_paper":
        _, mask = cv2.threshold(blurred, 100, 255, cv2.THRESH_BINARY_INV)
    elif background_mode == "dark_bed":
        _, mask = cv2.threshold(blurred, 50, 255, cv2.THRESH_BINARY)
    else:
        raise ValueError("Invalid background_mode. Choose 'white_paper' or 'dark_bed'.")

    kernel = np.ones((11, 11), np.uint8)
    processed_mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, kernel)
    processed_mask = cv2.morphologyEx(processed_mask, cv2.MORPH_OPEN, kernel)

    contours, _ = cv2.findContours(processed_mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    if not contours:
        raise ValueError(f"Target object not detected using mode '{background_mode}' within pixels Y:[{ymin}:{ymax}], X:[{xmin}:{xmax}].")

    largest_contour = max(contours, key=cv2.contourArea)
    rect = cv2.minAreaRect(largest_contour)
    box_points_crop = cv2.boxPoints(rect)
    box_points_global = box_points_crop + np.array([xmin, ymin], dtype=np.float32)
    box_points_int = np.int32(box_points_global)

    def pixel_to_world(u, v, H_mat):
        pt = np.array([u, v, 1.0], dtype=np.float32)
        world_pt = np.dot(H_mat, pt)
        return world_pt[0] / world_pt[2], world_pt[1] / world_pt[2]

    world_box = [pixel_to_world(pt[0], pt[1], H) for pt in box_points_int]
    side_1_mm = np.linalg.norm(np.array(world_box[0]) - np.array(world_box[1]))
    side_2_mm = np.linalg.norm(np.array(world_box[1]) - np.array(world_box[2]))

    length_mm = max(side_1_mm, side_2_mm)
    width_mm = min(side_1_mm, side_2_mm)

    contour_global = largest_contour + np.array([xmin, ymin], dtype=np.int32)
    min_v_pt = min(contour_global, key=lambda pt: pt[0][1])[0]
    base_v = max(box_points_global[:, 1])
    delta_v = max(0.0, base_v - min_v_pt[1])
    estimated_height_mm = delta_v * k_height

    # --- Longest Continuous Edge Tracking for Overlay ---
    epsilon = 0.02 * cv2.arcLength(largest_contour, True)
    approx_polygon = cv2.approxPolyDP(largest_contour, epsilon, True)
    
    max_edge_mm = 0.0
    best_edge_pts_crop = None
    best_edge_pts_global = None

    if len(approx_polygon) >= 2:
        poly_global = approx_polygon + np.array([xmin, ymin], dtype=np.int32)
        for i in range(len(poly_global)):
            pt1_crop = approx_polygon[i][0]
            pt2_crop = approx_polygon[(i + 1) % len(approx_polygon)][0]
            pt1_glob = poly_global[i][0]
            pt2_glob = poly_global[(i + 1) % len(poly_global)][0]
            
            w1 = pixel_to_world(pt1_glob[0], pt1_glob[1], H)
            w2 = pixel_to_world(pt2_glob[0], pt2_glob[1], H)
            edge_len = np.linalg.norm(np.array(w1) - np.array(w2))
            
            if edge_len > max_edge_mm:
                max_edge_mm = edge_len
                best_edge_pts_crop = (tuple(pt1_crop), tuple(pt2_crop))
                best_edge_pts_global = (tuple(pt1_glob), tuple(pt2_glob))

    # Surface Normal Check
    footprint_span = max(side_1_mm, side_2_mm, 1e-5)
    height_ratio = estimated_height_mm / footprint_span

    if height_ratio > 0.65:
        normal_vector = np.array([0.0, 1.0, 0.0], dtype=np.float32)
        surface_type = "Z-Axis Surface (Vertical Wall)"
    else:
        normal_vector = np.array([0.0, 0.0, 1.0], dtype=np.float32)
        surface_type = "XY-Plane Surface (Floor)"

    print(f"Mode: {background_mode} | Search Box Pixels -> Y: [{ymin}, {ymax}], X: [{xmin}, {xmax}]")
    print(f"Object Length: {length_mm:.2f} mm | Width: {width_mm:.2f} mm | Est. Height: {estimated_height_mm:.2f} mm")
    print(f"Longest Continuous Edge: {max_edge_mm:.2f} mm")
    print(f"Estimated Surface Normal: [{normal_vector[0]:.1f}, {normal_vector[1]:.1f}, {normal_vector[2]:.1f}] -> {surface_type}")

    # Optional Multi-Panel Debug Pipeline Export
    if save_debug_grid:
        def prep_panel(panel_img, title):
            if len(panel_img.shape) == 2:
                panel_img = cv2.cvtColor(panel_img, cv2.COLOR_GRAY2BGR)
            panel_resized = cv2.resize(panel_img, (640, 360))
            cv2.putText(panel_resized, title, (20, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 255, 255), 2, cv2.LINE_AA)
            return panel_resized

        p1 = prep_panel(cropped_img, "1. Raw Crop ROI")
        p2 = prep_panel(gray, "2. Grayscale")
        p3 = prep_panel(blurred, "3. Gaussian Blur")
        p4 = prep_panel(processed_mask, "4. Processed Mask")
        
        p5 = prep_panel(cropped_img, "5. Polygon Approximation")
        cv2.drawContours(p5, [approx_polygon], 0, (0, 255, 0), 2)

        p6 = prep_panel(cropped_img, "6. Longest Edge Overlay")
        cv2.drawContours(p6, [np.int32(box_points_crop)], 0, (0, 0, 255), 2)
        if best_edge_pts_crop:
            cv2.line(p6, best_edge_pts_crop[0], best_edge_pts_crop[1], (0, 255, 255), 3)
            cv2.putText(p6, f"Max Edge: {max_edge_mm:.1f}mm", (20, 330), cv2.FONT_HERSHEY_SIMPLEX, 0.5, (0, 255, 255), 2, cv2.LINE_AA)

        top_row = np.hstack([p1, p2, p3])
        bot_row = np.hstack([p4, p5, p6])
        debug_grid = np.vstack([top_row, bot_row])
        
        cv2.imwrite("object_detection_pipeline_debug_v3.png", debug_grid)
        print("Saved multi-panel debug pipeline to 'object_detection_pipeline_debug_v3.png'.")

    # Build Standard Unified Output Image
    output_img = img.copy()

    if show_ticks:
        step = 200
        tick_len = 20
        lime = (0, 255, 0)
        for x in range(0, w_full, step):
            cv2.line(output_img, (x, 0), (x, tick_len), lime, 2)
            cv2.putText(output_img, str(x), (x - 18, tick_len + 22), cv2.FONT_HERSHEY_SIMPLEX, 0.5, lime, 1, cv2.LINE_AA)
            cv2.line(output_img, (x, h_full), (x, h_full - tick_len), lime, 2)
            cv2.putText(output_img, str(x), (x - 18, h_full - tick_len - 10), cv2.FONT_HERSHEY_SIMPLEX, 0.5, lime, 1, cv2.LINE_AA)
        for y in range(0, h_full, step):
            cv2.line(output_img, (0, y), (tick_len, y), lime, 2)
            cv2.putText(output_img, str(y), (tick_len + 5, y + 5), cv2.FONT_HERSHEY_SIMPLEX, 0.5, lime, 1, cv2.LINE_AA)
            cv2.line(output_img, (w_full, y), (w_full - tick_len, y), lime, 2)
            cv2.putText(output_img, str(y), (w_full - tick_len - 55, y + 5), cv2.FONT_HERSHEY_SIMPLEX, 0.5, lime, 1, cv2.LINE_AA)

    overlay = output_img.copy()
    cv2.drawContours(overlay, [box_points_int], 0, (0, 255, 255), -1)
    cv2.addWeighted(overlay, 0.35, output_img, 0.65, 0, output_img)

    cv2.rectangle(output_img, (xmin, ymin), (xmax, ymax), (255, 255, 0), 2)
    cv2.drawContours(output_img, [box_points_int], 0, (0, 0, 255), 3)

    # Draw Longest Continuous Edge Overlay (Bright Yellow Line & Label)
    if best_edge_pts_global:
        cv2.line(output_img, best_edge_pts_global[0], best_edge_pts_global[1], (0, 255, 255), 4)
        mid_x = int((best_edge_pts_global[0][0] + best_edge_pts_global[1][0]) / 2)
        mid_y = int((best_edge_pts_global[0][1] + best_edge_pts_global[1][1]) / 2)
        cv2.putText(output_img, f"Edge: {max_edge_mm:.1f}mm", (mid_x - 30, mid_y - 10), 
                    cv2.FONT_HERSHEY_SIMPLEX, 0.55, (0, 255, 255), 2, cv2.LINE_AA)

    # Standard Dimension Summary Label
    label_pos = tuple(box_points_int[0])
    text_summary = f"L: {length_mm:.1f}mm | W: {width_mm:.1f}mm | H: {estimated_height_mm:.1f}mm"
    cv2.putText(output_img, text_summary, (label_pos[0], max(30, label_pos[1] - 15)), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 0, 255), 2, cv2.LINE_AA)

    cv2.imwrite("advanced_object_measurement_v3.png", output_img)
    print("Saved unified measurement summary to 'advanced_object_measurement_v3.png'.")
    return length_mm, width_mm, estimated_height_mm, max_edge_mm, normal_vector

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Automated object measurement with longest edge verification overlay.")
    parser.add_argument("--image", type=str, default="images/object_capture.png", help="Path to input image")
    parser.add_argument("--matrix", type=str, default="homography_matrix.npy", help="Path to homography matrix .npy file")
    parser.add_argument("--mode", type=str, default="white_paper", choices=["white_paper", "dark_bed"], help="Background mode")
    parser.add_argument("--k_height", type=float, default=0.15, help="Height scaling constant")
    parser.add_argument("--ymin", type=int, default=800, help="Top pixel boundary")
    parser.add_argument("--ymax", type=int, default=1600, help="Bottom pixel boundary")
    parser.add_argument("--xmin", type=int, default=1500, help="Left pixel boundary")
    parser.add_argument("--xmax", type=int, default=3200, help="Right pixel boundary")
    parser.add_argument("--no_ticks", action="store_false", dest="show_ticks", help="Disable lime edge ticks")
    parser.add_argument("--save_debug_grid", action="store_true", help="Generate multi-panel visual processing pipeline PNG")

    args = parser.parse_args()
    measure_object(
        image_path=args.image, matrix_path=args.matrix, background_mode=args.mode, 
        k_height=args.k_height, ymin=args.ymin, ymax=args.ymax, 
        xmin=args.xmin, xmax=args.xmax, show_ticks=args.show_ticks,
        save_debug_grid=args.save_debug_grid
    )