#!/bin/bash
# Nightly export of the pull requests, run by cron on the old stats server.
WORKDIR=/var/lib/reviewer-stats
DATE=$(date +%Y%m%d)
cd "$WORKDIR" || exit 1
while read -r repo; do
  python stats/export.py "$repo" </dev/null >"exports/$repo-$DATE.json"
done <repos.txt
if ! python stats/compute.py exports/*-"$DATE".json results/"$DATE"; then
  echo "compute failed" | mail -s "reviewer-stats failed" "$ADMIN_EMAIL"
fi
find exports -mtime +30 -exec rm {} \;
