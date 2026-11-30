import os
from flask import Flask, jsonify
import psycopg2

app = Flask(__name__)


def db_status():
    host = os.getenv("DB_HOST", "db")
    port = os.getenv("DB_PORT", "5432")
    db = os.getenv("POSTGRES_DB", os.getenv("DB_NAME", "campus"))
    user = os.getenv("POSTGRES_USER", os.getenv("DB_USER", "campus"))
    password = os.getenv("POSTGRES_PASSWORD", os.getenv("DB_PASSWORD", "dev-password"))
    try:
        conn = psycopg2.connect(
            host=host,
            port=port,
            dbname=db,
            user=user,
            password=password,
            connect_timeout=2,
        )
        conn.close()
        return "ok"
    except Exception as e:
        return f"degraded: {e.__class__.__name__}"


@app.get("/health")
def health():
    return jsonify(status="ok", service="campus-tasks", database=db_status())


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
