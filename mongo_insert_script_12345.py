import pymongo
import random
import string

# This script connects to a local MongoDB instance,
# creates a database and collection, and inserts a document.

# 1. Establish a connection to MongoDB
# Assumes MongoDB is running locally on the default port (27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# 2. Create or access a database named 'my_database'
db = client["my_database"]

# 3. Create or access a collection named 'my_collection'
collection = db["my_collection"]

# 4. Define a document to insert
# The document includes a random string for uniqueness
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# 5. Insert the document into the collection
result = collection.insert_one(document)

# 6. Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Optional: Print the inserted document
print("Inserted document:", document)

# Close the connection (optional, as it's done automatically when the script ends)
client.close()