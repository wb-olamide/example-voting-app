FROM python:3.11-slim AS base

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /usr/local/app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

FROM base AS dev

RUN pip install --no-cache-dir watchdog
ENV FLASK_ENV=development

CMD ["python", "app.py"]

FROM base AS final

COPY . .

RUN useradd --system --uid 10001 appuser && \
    chown -R appuser:appuser /usr/local/app

USER 10001

EXPOSE 80

CMD ["gunicorn", "app:app", "-b", "0.0.0.0:80", "--log-file", "-", "--access-logfile", "-", "--workers", "4", "--keep-alive", "0"]
