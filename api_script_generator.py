import os
import uuid

script_content = '''
import requests

# Example API call using the requests library
url = "https://jsonplaceholder.typicode.com/posts/1"
response = requests.get(url)

if response.status_code == 200:
    data = response.json()
    print("API call successful!")
    print("Title: ", data.get("title"))
    print("Body: ", data.get("body"))
else:
    print(f"API call failed with status code {response.status_code}")
'''

# Generate a random filename
random_filename = f"api_call_script_{str(uuid.uuid4())[:8]}.py"

# Write the script content to the new file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Python script created: {random_filename}")