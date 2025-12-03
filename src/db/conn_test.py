# src/db/conn_test.py

import os
from dotenv import load_dotenv
import psycopg2

# Load variables from .env in project root
load_dotenv()

def main():
    try:
        conn = psycopg2.connect(
            dbname=os.getenv("POSTGRES_DB"),
            user=os.getenv("POSTGRES_USER"),
            password=os.getenv("POSTGRES_PASSWORD"),
            host=os.getenv("POSTGRES_HOST"),
            port=os.getenv("POSTGRES_PORT")
        )
        print("✔ Connected to database successfully!")

        cur = conn.cursor()
        cur.execute("SELECT COUNT(*) FROM shipments;")
        count = cur.fetchone()
        print("Shipments count:", count)

        cur.close()
        conn.close()
        print("✔ Connection closed cleanly.")

    except Exception as e:
        print("❌ Error connecting to database:")
        print(e)

if __name__ == "__main__":
    main()
