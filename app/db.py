# app/db.py
import psycopg2
import os

def get_conn():
    return psycopg2.connect(
        dbname=os.getenv("POSTGRES_DB"),
        user=os.getenv("POSTGRES_USER"),
        password=os.getenv("POSTGRES_PASSWORD"),
        host=os.getenv("POSTGRES_HOST", "db"),  # Domyślnie "db" dla Dockera
        port=os.getenv("POSTGRES_PORT", "5432")
    )

def insert_weather_data(temp, wind, timestamp):
    conn = get_conn()
    cur = conn.cursor()
    cur.execute("""
        CREATE TABLE IF NOT EXISTS weather (
            id SERIAL PRIMARY KEY,
            temperature REAL,
            windspeed REAL,
            timestamp TIMESTAMP
        )
    """)
    cur.execute(
        "INSERT INTO weather (temperature, windspeed, timestamp) VALUES (%s, %s, %s)",
        (temp, wind, timestamp)
    )
    conn.commit()
    cur.close()
    conn.close()

def log_error(msg):
    import os
    log_dir = os.path.join(os.path.dirname(__file__), 'logs')
    os.makedirs(log_dir, exist_ok=True)  # Utwórz folder jeśli nie istnieje
    with open(os.path.join(log_dir, "errors.log"), "a") as f:
        f.write(msg + "\n")