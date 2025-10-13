import random
import string
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or one configured at the default address)
try:
    client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000) # 5 second timeout

    # Select the database and collection
    db = client['test_database']
    collection = db['test_collection']

    # Document to be inserted
    document = {
        "name": "John Doe",
        "age": 35,
        "city": "New York"
    }

    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    connection_successful = True
except Exception as e:
    print(f"Could not connect to MongoDB or insert document: {e}")
    connection_successful = False

# Generate a random filename
random_filename = 'mongo_script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save this script to the random filename
with open(__file__, 'r') as original_script:
    script_content = original_script.read()

with open(random_filename, 'w') as new_file:
    new_file.write(script_content)

print(f"Script saved to {random_filename}")

# Close the MongoDB connection
client.close()
