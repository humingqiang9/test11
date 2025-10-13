import os
import random
import string

# The Python script content to be written to the new file
script_content = '''import requests

def fetch_and_save_data():
    # Example API call to JSONPlaceholder
    response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
    data = response.json()

    # Save the response data to a file
    with open('api_response.json', 'w') as f:
        f.write(str(data))

if __name__ == "__main__":
    fetch_and_save_data()
'''

# Generate a random filename
random_filename = "script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
full_path = os.path.join("/workspace", random_filename)

# Write the script content to the new file
with open(full_path, 'w') as f:
    f.write(script_content)

print(f"Python script created: {full_path}")