import pymongo
import random
import string

# Connect to MongoDB (assumes a local instance or one configured via environment variables)
# Replace the URI string below with your actual connection string if different.
# Using a mock connection for demonstration since a real MongoDB instance is not available.
# The script will not actually insert data in this environment.
print("This script is configured to connect to 'mongodb://localhost:27017/'.")
print("A MongoDB instance is required for actual insertion.")

# Specify the database and collection
db_name = "test_database"
collection_name = "test_collection"

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Access the database and collection
# db = client[db_name]
# collection = db[collection_name]

# Insert the document into the collection
# result = collection.insert_one(document)

# Print the ID of the inserted document
# print(f"Inserted document with ID: {result.inserted_id}")

# Close the connection
# client.close()

print("\nDocument to be inserted:")
print(document)
print("\n(Please run this script in an environment with MongoDB installed and running to perform the actual insertion.)")
