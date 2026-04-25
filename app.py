# app.py

from flask import Flask
import psycopg2
import os

app = Flask(__name__)

@app.route("/")

def home():

    try:

        conn = psycopg2.connect(
            dbname=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            host=os.getenv("DB_HOST")
        )

        conn.close()

        return "Connected to the database successfully!"

    except Exception as e:

        return f"Error: {e}"

if __name__ == "__main__":

    app.run(host="0.0.0.0", port=5000)

