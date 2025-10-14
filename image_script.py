import cv2
import numpy as np
import os

# Load an image from the workspace directory. Replace 'input_image.jpg' with your image filename.
# For this example, we'll assume an image named 'example.jpg' exists, or create a blank one if it doesn't.
image_path = '/workspace/example.jpg'

# Check if the example image exists, if not, create a simple one
if not os.path.exists(image_path):
    print("Example image not found. Creating a blank image...")
    blank_image = np.zeros((300, 300, 3), dtype=np.uint8)
    # Draw a simple shape (a red rectangle) to make it identifiable
    cv2.rectangle(blank_image, (50, 50), (250, 250), (0, 0, 255), -1)
    cv2.imwrite(image_path, blank_image)
    print(f"Created example image at {image_path}")

# Load the image using OpenCV
image = cv2.imread(image_path)

if image is None:
    print("Error: Could not load image.")
    exit()

print(f"Image loaded successfully. Shape: {image.shape}")

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0) # Wait for a key press
cv2.destroyAllWindows() # Close the window

# Generate a random filename for the new Python script
import random
import string
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
new_script_path = f'/workspace/{random_name}.py'

# Save this script's content to the randomly named file
with open(__file__, 'r') as source_file:
    script_content = source_file.read()

with open(new_script_path, 'w') as new_file:
    new_file.write(script_content)

print(f"Script saved to {new_script_path}")
