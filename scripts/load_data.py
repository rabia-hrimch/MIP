
import csv
import os
from pathlib import Path

import psycopg2
from psycopg2 import sql
from dotenv import load_dotenv


# --------------------------------------------------
# 1. Project paths and environment variables
# --------------------------------------------------

PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data" / "processed"

load_dotenv(PROJECT_ROOT / ".env")


# --------------------------------------------------
# 2. Database configuration
# --------------------------------------------------

DB_CONFIG = {
    "host": os.getenv("DB_HOST"),
    "port": os.getenv("DB_PORT"),
    "database": os.getenv("DB_NAME"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
}

missing_settings = [
    key for key, value in DB_CONFIG.items()
    if not value
]

if missing_settings:
    raise ValueError(
        f"Missing database settings: {missing_settings}"
    )


# --------------------------------------------------
# 3. CSV files and loading order
# --------------------------------------------------

TABLE_FILES = [
    ("customers", "olist_customers_clean.csv"),
    ("sellers", "olist_sellers_clean.csv"),
    ("category_translation", "product_category_name_translation_clean.csv"),
    ("products", "olist_products_clean.csv"),
    ("orders", "olist_orders_clean.csv"),
    ("order_items", "olist_order_items_clean.csv"),
    ("order_payments", "olist_order_payments_clean.csv"),
    ("order_reviews", "olist_order_reviews_clean.csv"),
    ("geolocation", "olist_geolocation_clean.csv"),
    ("marketing_qualified_leads", "olist_marketing_qualified_leads_clean.csv"),
    ("closed_deals", "olist_closed_deals_clean.csv"),
]


# --------------------------------------------------
# 4. Load data
# --------------------------------------------------

connection = None

try:
    connection = psycopg2.connect(**DB_CONFIG)
    connection.autocommit = False

    cursor = connection.cursor()

    print("=" * 60)
    print("MARKETPLACE INTELLIGENCE - DATA LOADING")
    print("=" * 60)

    print("Connected to:", DB_CONFIG["database"])

    # Check that all destination tables are empty.
    for table_name, _ in TABLE_FILES:
        cursor.execute(
            sql.SQL("SELECT COUNT(*) FROM {}").format(
                sql.Identifier(table_name)
            )
        )

        existing_rows = cursor.fetchone()[0]

        if existing_rows > 0:
            raise RuntimeError(
                f"Table '{table_name}' is not empty "
                f"({existing_rows} existing rows). "
                "Loading stopped to prevent duplicate data."
            )

    total_loaded = 0

    for table_name, file_name in TABLE_FILES:

        file_path = DATA_DIR / file_name

        if not file_path.exists():
            raise FileNotFoundError(
                f"CSV file not found: {file_path}"
            )

        print(f"\nLoading table: {table_name}")
        print(f"Source file: {file_name}")

        # Read CSV header.
        with open(
            file_path,
            mode="r",
            encoding="utf-8-sig",
            newline=""
        ) as csv_file:

            reader = csv.reader(csv_file)
            csv_columns = next(reader)

        if not csv_columns:
            raise ValueError(
                f"CSV file has no columns: {file_name}"
            )

        # Get PostgreSQL table columns.
        cursor.execute(
            """
            SELECT column_name
            FROM information_schema.columns
            WHERE table_schema = 'public'
              AND table_name = %s
            ORDER BY ordinal_position;
            """,
            (table_name,)
        )

        db_columns = [
            row[0] for row in cursor.fetchall()
        ]

        if csv_columns != db_columns:
            raise ValueError(
                f"Column mismatch in table '{table_name}'.\n"
                f"CSV columns: {csv_columns}\n"
                f"Database columns: {db_columns}"
            )

        # Build COPY command safely.
        copy_query = sql.SQL(
            """
            COPY {} ({})
            FROM STDIN
            WITH (
                FORMAT CSV,
                HEADER TRUE,
                NULL ''
            );
            """
        ).format(
            sql.Identifier(table_name),
            sql.SQL(", ").join(
                sql.Identifier(column)
                for column in csv_columns
            )
        )

        # Load CSV into PostgreSQL.
        with open(
            file_path,
            mode="r",
            encoding="utf-8-sig",
            newline=""
        ) as csv_file:

            cursor.copy_expert(
                copy_query.as_string(connection),
                csv_file
            )

        # Verify inserted row count.
        cursor.execute(
            sql.SQL("SELECT COUNT(*) FROM {}").format(
                sql.Identifier(table_name)
            )
        )

        loaded_rows = cursor.fetchone()[0]

        total_loaded += loaded_rows

        print(f"Successfully loaded: {loaded_rows:,} rows")

    # Commit only after every table loads successfully.
    connection.commit()

    print("\n" + "=" * 60)
    print("ALL TABLES LOADED SUCCESSFULLY!")
    print("=" * 60)

    print(f"Total tables loaded: {len(TABLE_FILES)}")
    print(f"Total rows loaded: {total_loaded:,}")

except Exception as error:

    if connection is not None:
        connection.rollback()

    print("\nDATA LOADING FAILED")
    print("Transaction rolled back.")
    print("Error:", error)

    raise

finally:

    if connection is not None:
        connection.close()
        print("\nDatabase connection closed.")
