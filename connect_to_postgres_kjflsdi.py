import psycopg2

def connect_to_db():
    """
    Connects to a PostgreSQL database using psycopg2.

    Replace the connection parameters with your actual database details.
    """
    try:
        # Connection parameters - replace these with your actual DB details
        connection = psycopg2.connect(
            host="localhost",      # e.g., 'localhost' or an IP address
            database="your_db_name",
            user="your_username",
            password="your_password",
            port=5432              # default PostgreSQL port
        )
        print("Successfully connected to the database!")
        return connection

    except psycopg2.OperationalError as e:
        print(f"Error connecting to database: {e}")
        return None

if __name__ == "__main__":
    conn = connect_to_db()
    if conn:
        # Perform database operations here
        # For example, creating a cursor:
        # cursor = conn.cursor()
        # ... your code ...
        conn.close()
        print("Connection closed.")