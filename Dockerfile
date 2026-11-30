FROM python:3.12-slim-trixie@sha256:5b5fe805d367f8f5a359ded6ab2652b7f9a206453ee6ee789c0045ba6ec15016

ENV HOTSPOT="" \
    DISCORD_WEBHOOK="" \
    BOBCAT_LOCAL_ENDPOINT="" \
    WELLNESS_CHECK_HOURS="8"

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get -y upgrade \
    && apt-get install -y --no-install-recommends cron \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /hds
COPY requirements.txt .
RUN python -m pip install --no-cache-dir --upgrade pip==26.3 \
    && python -m pip install --no-cache-dir -r requirements.txt

COPY entrypoint.sh env_to_config.py hds.py ./
COPY new-activity_history.json activity_history.json
COPY new-config.json config.json
ENTRYPOINT ["./entrypoint.sh"]
