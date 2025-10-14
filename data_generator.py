import json
import random
import string

def generate_mock_data():
    """Generates a mock JSON data structure."""
    data = {
        "users": [
            {
                "id": i,
                "name": "".join(random.choices(string.ascii_letters, k=6)),
                "email": f"user{i}@example.com",
                "active": random.choice([True, False])
            }
            for i in range(1, random.randint(3, 6))
        ],
        "meta": {
            "total_count": random.randint(10, 50),
            "page": 1,
            "has_more": random.choice([True, False])
        }
    }
    return data

def save_to_random_file(data):
    """Saves the data to a randomly named JSON file."""
    filename = "api_response_" + "".join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    return filename

if __name__ == "__main__":
    mock_data = generate_mock_data()
    saved_filename = save_to_random_file(mock_data)
    print(f"Mock data saved to {saved_filename}")