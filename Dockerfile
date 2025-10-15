FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install cron and clean up apt caches to keep image small
RUN apt-get update \
    && apt-get install -y --no-install-recommends cron \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

# Cron
# ensure you have a local file named `cronjob` in the repo root with a valid cron entry
COPY cronjob /etc/cron.d/weather-cron
RUN chmod 0644 /etc/cron.d/weather-cron && crontab /etc/cron.d/weather-cron

# Log folder
RUN mkdir -p /app/logs

CMD ["cron", "-f"]


