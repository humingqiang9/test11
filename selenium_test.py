import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Initialize the Chrome WebDriver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Generate a random filename
    filename = generate_random_filename()

    # Save the current script (or any content) to the random file
    # Here we are saving the script's own content as an example
    with open(filename, 'w') as f:
        f.write('''import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service

def generate_random_filename():
    \"\"\"Generates a random filename with a .py extension.\"\"\"
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f\"{random_string}.py\"

# Initialize the Chrome WebDriver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get(\"https://www.google.com\")

    # Generate a random filename
    filename = generate_random_filename()

    # Save the current script (or any content) to the random file
    # Here we are saving the script's own content as an example
    with open(filename, 'w') as f:
        f.write(\"This is where the content to save would go.\\n\")
        f.write(f\"# The file {filename} was created.\\n\")

finally:
    # Close the browser
    driver.quit()

print(f\"Google opened and content saved to {filename}\")
''')

finally:
    # Close the browser
    driver.quit()

print(f"Google opened and content saved to {filename}")
