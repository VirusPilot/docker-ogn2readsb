FROM python:3.13-slim

WORKDIR /app

RUN apt-get update \
    && apt-get install --yes --no-install-recommends ca-certificates git \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch main https://github.com/VirusPilot/ogn-asterix-bridge.git /tmp/ogn-asterix-bridge \
    && cp -a /tmp/ogn-asterix-bridge/. /app/ \
    && rm -rf /tmp/ogn-asterix-bridge

ENTRYPOINT ["python3", "/app/bridge.py"]
