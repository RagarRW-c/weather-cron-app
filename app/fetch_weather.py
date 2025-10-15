# app/fetch_weather.py
import requests
import psycopg2
import os
from datetime import datetime

from db import insert_weather_data, log_error


def fetch_weather():
    try:
        response = requests.get(
            "https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&current_weather=true"
        )

        if response.status_code == 200:
            data = response.json()
            temp = data["current_weather"]["temperature"]
            wind = data["current_weather"]["windspeed"]
            timestamp = datetime.utcnow()

            insert_weather_data(temp, wind, timestamp)
            print("✅ Pogoda zapisana do bazy.")
        else:
            log_error(f"Błąd HTTP: {response.status_code}")
    except Exception as e:
        log_error(f"Błąd fetch_weather: {str(e)}")


if __name__ == "__main__":
    fetch_weather()
