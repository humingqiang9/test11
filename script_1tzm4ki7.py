import requests

def fetch_and_save_data():
    # Example API call to JSONPlaceholder
    response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
    data = response.json()

    # Save the response data to a file
    with open('api_response.json', 'w') as f:
        f.write(str(data))

if __name__ == "__main__":
    fetch_and_save_data()
