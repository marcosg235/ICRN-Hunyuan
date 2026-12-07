#!/usr/bin/env python3
import cv2
import os
import argparse

def main():
    # Set up command-line arguments
    parser = argparse.ArgumentParser(description="Webcam image capture tool.")
    parser.add_argument("-i", "--index", type=int, default=1, help="Webcam index (default: 1)")
    parser.add_argument("-w", "--width", type=int, default=3840, help="Frame width (default: 3840)")
    parser.add_argument("--height", type=int, default=2160, help="Frame height (default: 2160)")
    parser.add_argument("-o", "--output", type=str, default="mid-print_images", help="Output directory")
    args = parser.parse_args()

    # Initialize the webcam
    cap = cv2.VideoCapture(args.index)
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, args.width)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, args.height)

    if not cap.isOpened():
        raise IOError(f"Cannot open webcam at index {args.index}. Check connection.")

    os.makedirs(args.output, exist_ok=True)
    img_counter = 0

    print(f"Webcam initialized (Index: {args.index}, Resolution: {args.width}x{args.height})")
    print(f"Saving to folder: '{args.output}/'")
    print("Press SPACE to capture an image. Press ESC to exit.")
    
    while True:
        ret, frame = cap.read()
        if not ret:
            print("Failed to grab frame.")
            break

        cv2.imshow("Webcam Feed", frame)

        k = cv2.waitKey(1)
        if k % 256 == 27:  # ESC pressed
            print("Closing capture tool...")
            break
        elif k % 256 == 32:  # SPACE pressed
            img_name = os.path.join(args.output, f"pause_{img_counter:02d}.jpg")
            cv2.imwrite(img_name, frame)
            print(f"Saved {img_name}")
            img_counter += 1

    cap.release()
    cv2.destroyAllWindows()

if __name__ == "__main__":
    main()