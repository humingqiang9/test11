import sqlite3
import random
import string

# Generate a random table name
table_name = ''.join(random.choices(string.ascii_lowercase, k=10))

# Connect to SQLite database (or create it)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create the table with the random name
create_table_query = f"""
CREATE TABLE IF NOT EXISTS {table_name} (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    age INTEGER
);
"""

cursor.execute(create_table_query)
conn.commit()

print(f"Created table: {table_name}")
print("Schema:")
cursor.execute(f"PRAGMA table_info({table_name});")
schema = cursor.fetchall()
for column in schema:
    print(column)

conn.close()
