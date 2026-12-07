import cv2
import numpy as np

def generate_calibration_board(
    squares_x=15, 
    squares_y=12, 
    square_size_mm=15.0, 
    dpi=300, 
    output_filename="calibration_board_with_ruler.png"
):
    # Calculate pixels per millimeter at target DPI
    px_per_mm = dpi / 25.4
    square_px = int(square_size_mm * px_per_mm)
    
    # Board dimensions in pixels
    board_w = squares_x * square_px
    board_h = squares_y * square_px
    
    # Canvas dimensions (add 100 pixels margin around for the ruler and white space)
    margin = int(20 * px_per_mm) # 20mm margin
    ruler_space = int(30 * px_per_mm) # Space for ruler at the bottom
    
    canvas_w = board_w + (2 * margin)
    canvas_h = board_h + (2 * margin) + ruler_space
    
    # Create white canvas
    canvas = np.ones((canvas_h, canvas_w, 3), dtype=np.uint8) * 255
    
    # Draw checkerboard inside margin
    start_x = margin
    start_y = margin
    
    for y in range(squares_y):
        for x in range(squares_x):
            if (x + y) % 2 == 1:
                pt1 = (start_x + x * square_px, start_y + y * square_px)
                pt2 = (start_x + (x + 1) * square_px, start_y + (y + 1) * square_px)
                cv2.rectangle(canvas, pt1, pt2, (0, 0, 0), -1)
                
    # Draw a secondary verification ruler along the bottom margin
    ruler_y = start_y + board_h + int(10 * px_per_mm)
    ruler_start_x = start_x
    ruler_length_mm = squares_x * square_size_mm
    ruler_end_x = ruler_start_x + int(ruler_length_mm * px_per_mm)
    
    # Main horizontal ruler line
    cv2.line(canvas, (ruler_start_x, ruler_y), (ruler_end_x, ruler_y), (0, 0, 0), 2)
    
    # Tick marks every 10 mm
    for mm in range(0, int(ruler_length_mm) + 1, 10):
        tick_x = ruler_start_x + int(mm * px_per_mm)
        tick_height = 15 if mm % 50 == 0 else 8
        cv2.line(canvas, (tick_x, ruler_y), (tick_x, ruler_y + tick_height), (0, 0, 0), 2)
        
        # Add labels for major ticks (every 50mm)
        if mm % 50 == 0:
            cv2.putText(
                canvas, f"{mm}mm", (tick_x - 15, ruler_y + 30),
                cv2.FONT_HERSHEY_SIMPLEX, 0.4, (0, 0, 0), 1, cv2.LINE_AA
            )
            
    # Save high-resolution lossless image
    cv2.imwrite(output_filename, canvas)
    print(f"Calibration board generated: {output_filename} ({canvas_w}x{canvas_h} px at {dpi} DPI)")

if __name__ == "__main__":
    generate_calibration_board()