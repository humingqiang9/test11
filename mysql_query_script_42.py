import mysql.connector
import os

def execute_select_query():
    # Database connection details (replace with your own)
    config = {
        'user': os.getenv('DB_USER', 'your_username'),
        'password': os.getenv('DB_PASSWORD', 'your_password'),
        'host': os.getenv('DB_HOST', 'localhost'),
        'database': os.getenv('DB_NAME', 'your_database'),
        'raise_on_warnings': True
    }

    cnx = None
    cursor = None
    try:
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()

        # Define your SELECT query here
        query = "SELECT * FROM your_table_name LIMIT 10;" # Example query
        cursor.execute(query)

        # Fetch all results
        rows = cursor.fetchall()

        # Print results
        for row in rows:
            print(row)

    except mysql.connector.Error as err:
        print(f"Error: {err}")
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

if __name__ == "__main__":
    execute_select_query()