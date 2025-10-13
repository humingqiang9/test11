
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
