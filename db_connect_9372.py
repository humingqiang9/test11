import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database."""
  try:
    # Connection parameters - replace with your actual database credentials
    connection_params = {
        'host': 'localhost',      # e.g., 'localhost' or an IP address
        'database': 'your_db',    # your database name
        'user': 'your_user',      # your database user
        'password': 'your_pass',  # your password
        'port': '5432'            # default PostgreSQL port
    }

    connection = psycopg2.connect(**connection_params)
    print("Connected to PostgreSQL database!")
    return connection

  except (Exception, psycopg2.DatabaseError) as error:
    print(f"Error while connecting to PostgreSQL: {error}")
    return None

def main():
  conn = connect_to_db()
  if conn:
    cursor = conn.cursor()
    # Example query
    cursor.execute('SELECT version();')
    db_version = cursor.fetchone()
    print(f"PostgreSQL Database Version: {db_version[0]}")
    # Close connections
    cursor.close()
    conn.close()
    print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    main()