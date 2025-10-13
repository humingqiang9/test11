import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path_to_your_image.jpg' with the actual path to your image file
image_path = 'path_to_your_image.jpg' # This is a placeholder, see the next line
# For this example, we'll create a simple synthetic image instead of loading a real one
# because we don't have a specific image file in the workspace.
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0]  # Fill the image with blue color



# Save the image to a file
# Generate a random filename
random_filename = f"random_image_output_{np.random.randint(10000, 99999)}.jpg"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
