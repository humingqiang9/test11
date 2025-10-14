import json
import random
import string

def generate_mock_data():
    """Generates a mock JSON object for API response."""
    data = {
        "users": [
            {"id": i, "name": f"User {i}", "email": f"user{i}@example.com", "active": random.choice([True, False])}
            for i in range(1, random.randint(3, 6))
        ],
        "meta": {
            "total": random.randint(10, 100),
            "page": 1,
            "per_page": 10
        }
    }
    return data

def save_to_random_file(data):
    """Saves the data to a randomly named JSON file."""
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.json'
    file_path = f"/workspace/{random_name}"
    
    with open(file_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    
    print(f"Data saved to {file_path}")
    return file_path

if __name__ == "__main__":
    mock_data = generate_mock_data()
    file_path = save_to_random_file(mock_data)