# DS-0002 and CKV_DOCKER_3 (no USER): the cron daemon must start as root to run its jobs
# DS-0026 (no HEALTHCHECK): cron is the main process, the container stops when it stops
# checkov:skip=CKV_DOCKER_3:the cron daemon must start as root to run its jobs
FROM ubuntu:26.04
# postfix and ca-certificates are named because recommended packages are not installed:
# nightly.sh sends mail, and export.py calls the code host over HTTPS.
# Versions are not pinned: the Ubuntu archive drops old ones, which breaks the build
# hadolint ignore=DL3008
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates cron mailutils postfix python3 \
    && rm -rf /var/lib/apt/lists/*
COPY . /opt/reviewer-stats
RUN chmod 755 /opt/reviewer-stats
CMD ["cron", "-f"]
