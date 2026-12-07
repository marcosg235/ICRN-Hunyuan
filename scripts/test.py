import cv2
import numpy as np
from PIL import Image  # pip install pillow

# 1. Page and schematic physical dimensions (mm)
PAPER_SIZE = "LETTER"  # Switch to "A4" if using A4 paper
PAPER_DIMS_MM = {
    "LETTER": (215.9, 279.4),
    "A4":     (210.0, 297.0),
}

DPI = 600.0
PX_PER_MM = DPI / 25.4
SHEET_MM = 125.0
ACTIVE_MM = 100.0
INNER_MARGIN_MM = (SHEET_MM - ACTIVE_MM) / 2.0  # 12.5 mm border around active 100x100 mm area

page_w_mm, page_h_mm = PAPER_DIMS_MM[PAPER_SIZE]
W = int(round(page_w_mm * PX_PER_MM))
H = int(round(page_h_mm * PX_PER_MM))
canvas = np.ones((H, W, 3), dtype=np.uint8) * 255

# Center the 125x125 mm schematic on the standard page
box_x0 = (page_w_mm - SHEET_MM) / 2.0
box_y0 = (page_h_mm - SHEET_MM) / 2.0

# Origin (0, 0) mm of your homography coordinate system = P1 (Top-Left anchor)
origin_x = box_x0 + INNER_MARGIN_MM
origin_y = box_y0 + INNER_MARGIN_MM

def page_mm_to_px(x_mm, y_mm):
    return (int(round(x_mm * PX_PER_MM)), int(round(y_mm * PX_PER_MM)))

def active_mm_to_px(pts_mm):
    shifted = pts_mm + np.array([origin_x, origin_y], dtype=np.float32)
    return np.round(shifted * PX_PER_MM).astype(int)

def mm_len(val_mm):
    return max(1, int(round(val_mm * PX_PER_MM)))

# 2. Ground-truth coordinates (in mm relative to P1)
anchors_mm = np.array([
    [0.0,   0.0],    # P1 (Top-Left)
    [100.0, 0.0],    # P2 (Top-Right)
    [100.0, 100.0],  # P3 (Bottom-Right)
    [0.0,   100.0]   # P4 (Bottom-Left)
], dtype=np.float32)

val_mm = np.array([
    [50.0, 50.0],    # V1 (Center)
    [25.0, 25.0],    # V2 (Top-Left inner)
    [75.0, 25.0],    # V3 (Top-Right inner)
    [75.0, 75.0],    # V4 (Bottom-Right inner)
    [25.0, 75.0]     # V5 (Bottom-Left inner)
], dtype=np.float32)

# 3. Draw 125x125 mm outer trim border
cv2.rectangle(
    canvas,
    page_mm_to_px(box_x0, box_y0),
    page_mm_to_px(box_x0 + SHEET_MM, box_y0 + SHEET_MM),
    (130, 130, 130),
    mm_len(0.25)
)

# 4. Draw 10 mm reference grid inside the 100x100 mm active area
for g_mm in range(0, 101, 10):
    p0, p1 = active_mm_to_px(np.array([[g_mm, 0.0], [g_mm, 100.0]]))
    cv2.line(canvas, tuple(p0), tuple(p1), (210, 210, 210), mm_len(0.15))
    p2, p3 = active_mm_to_px(np.array([[0.0, g_mm], [100.0, g_mm]]))
    cv2.line(canvas, tuple(p2), tuple(p3), (210, 210, 210), mm_len(0.15))

# 5. Draw 100x100 mm active box, diagonals, and 30 mm radius circle
tl, tr, br, bl = active_mm_to_px(anchors_mm)
center_px = tuple(active_mm_to_px(np.array([[50.0, 50.0]]))[0])
cv2.rectangle(canvas, tuple(tl), tuple(br), (0, 0, 0), mm_len(0.4))
cv2.line(canvas, tuple(tl), tuple(br), (0, 0, 0), mm_len(0.2))
cv2.line(canvas, tuple(tr), tuple(bl), (0, 0, 0), mm_len(0.2))
cv2.circle(canvas, center_px, mm_len(30.0), (0, 0, 0), mm_len(0.35))

# 6. Draw 4 outer anchor crosshairs (P1-P4)
for idx, (ax, ay) in enumerate(active_mm_to_px(anchors_mm)):
    r, arm = mm_len(2.5), mm_len(3.8)
    cv2.circle(canvas, (ax, ay), r, (0, 0, 0), mm_len(0.35))
    cv2.line(canvas, (ax - arm, ay), (ax + arm, ay), (0, 0, 0), mm_len(0.3))
    cv2.line(canvas, (ax, ay - arm), (ax, ay + arm), (0, 0, 0), mm_len(0.3))
    cv2.putText(canvas, f"P{idx+1}", (ax + mm_len(3.0), ay - mm_len(2.2)),
                cv2.FONT_HERSHEY_SIMPLEX, 1.8, (0, 0, 0), mm_len(0.35))

# 7. Draw 5 interior validation crosshairs (V1-V5)
for idx, (vx, vy) in enumerate(active_mm_to_px(val_mm)):
    r, arm = mm_len(1.6), mm_len(2.5)
    cv2.circle(canvas, (vx, vy), r, (0, 0, 0), mm_len(0.25))
    cv2.line(canvas, (vx - arm, vy), (vx + arm, vy), (0, 0, 0), mm_len(0.25))
    cv2.line(canvas, (vx, vy - arm), (vx, vy + arm), (0, 0, 0), mm_len(0.25))
    cv2.putText(canvas, f"V{idx+1}", (vx + mm_len(2.0), vy - mm_len(1.5)),
                cv2.FONT_HERSHEY_SIMPLEX, 1.4, (0, 0, 0), mm_len(0.3))

# 8. Asymmetric "L" orientation marker near P1
l0 = tuple(active_mm_to_px(np.array([[4.0, 4.0]]))[0])
l1 = tuple(active_mm_to_px(np.array([[14.0, 6.5]]))[0])
l2 = tuple(active_mm_to_px(np.array([[6.5, 14.0]]))[0])
cv2.rectangle(canvas, l0, l1, (0, 0, 0), -1)
cv2.rectangle(canvas, l0, l2, (0, 0, 0), -1)

# 9. Add a 100.0 mm scale verification bar below the 125x125 mm box
bar_y = box_y0 + SHEET_MM + 15.0
cv2.line(canvas, page_mm_to_px(origin_x, bar_y), page_mm_to_px(origin_x + 100.0, bar_y), (0, 0, 0), mm_len(0.35))
cv2.line(canvas, page_mm_to_px(origin_x, bar_y - 2.5), page_mm_to_px(origin_x, bar_y + 2.5), (0, 0, 0), mm_len(0.35))
cv2.line(canvas, page_mm_to_px(origin_x + 100.0, bar_y - 2.5), page_mm_to_px(origin_x + 100.0, bar_y + 2.5), (0, 0, 0), mm_len(0.35))
cv2.putText(canvas, "SCALE CHECK: 100.0 mm (125x125 mm outer border)",
            page_mm_to_px(origin_x, bar_y + 6.0),
            cv2.FONT_HERSHEY_SIMPLEX, 1.2, (0, 0, 0), mm_len(0.25))

# 10. Save exact-scale PDF and ground-truth numpy arrays
pdf_name = f"test_schematic_{PAPER_SIZE.lower()}_125mm.pdf"
Image.fromarray(cv2.cvtColor(canvas, cv2.COLOR_BGR2RGB)).save(pdf_name, resolution=DPI)
np.save("anchors_mm.npy", anchors_mm)
np.save("val_mm.npy", val_mm)
print(f"Saved {pdf_name} ({page_w_mm} x {page_h_mm} mm) with centered 125x125 mm target.")