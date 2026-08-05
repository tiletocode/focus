FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/focus

COPY focus ./focus
COPY resource.sh ./resource.sh

RUN chmod +x /opt/focus/focus /opt/focus/resource.sh

ENTRYPOINT ["/opt/focus/resource.sh"]
