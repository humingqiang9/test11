import cv2
import numpy as np
import os

# Load an image from file
image_path = 'path/to/your/image.jpg'  # Replace with your image path
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Save the loaded image to a new file with a random name
    # Generate a random filename
    random_filename = f"random_output_{np.random.randint(10000, 99999)}.jpg"
    
    # Save the image
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")
