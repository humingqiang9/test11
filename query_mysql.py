import mysql.connector
import uuid

# Database configuration
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',
    'database': 'your_database',
    'raise_on_warnings': True
}

def execute_select_query(query):
    """
    Connects to the MySQL database, executes a SELECT query, and prints the results.
    """
    try:
        # Establish the connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()

        # Execute the query
        cursor.execute(query)

        # Fetch all results
        results = cursor.fetchall()

        # Print the results
        for row in results:
            print(row)

    except mysql.connector.Error as err:
        print(f"Error: {err}")
    finally:
        # Close the cursor and connection
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

if __name__ == "__main__":
    # Example SELECT query
    select_query = "SELECT * FROM your_table LIMIT 5;"
    execute_select_query(select_query)
