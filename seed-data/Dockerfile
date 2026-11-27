FROM python:3.11-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends apache2-utils && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /seed

COPY . .

RUN python make-data.py && \
    useradd --system --uid 10001 appuser && \
    chown -R appuser:appuser /seed

USER 10001

CMD ["/seed/generate-votes.sh"]
