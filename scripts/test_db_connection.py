
import os
import psycopg2
from dotenv import load_dotenv

# Load environment variables from .env
load_dotenv()

# Read database configuration
db_config = {
    "host": os.getenv("DB_HOST"),
    "port": os.getenv("DB_PORT"),
    "database": os.getenv("DB_NAME"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
}

# Check that all settings are provided
missing_settings = [
    key for key, value in db_config.items()
    if not value
]

if missing_settings:
    raise ValueError(
        f"Missing database settings: {missing_settings}"
    )

# Connect to PostgreSQL
connection = None

try:
    connection = psycopg2.connect(**db_config)

    cursor = connection.cursor()

    cursor.execute("""
        SELECT
            current_database(),
            current_user,
            version();
    """)

    result = cursor.fetchone()

    print("Database connection successful!")
    print("Database:", result[0])
    print("User:", result[1])
    print("PostgreSQL version:", result[2])

    cursor.close()

except psycopg2.Error as error:
    print("Database connection failed.")
    print("Error:", error)

finally:
    if connection is not None:
        connection.close()
        print("Database connection closed.")
