#!/bin/bash
# healthcheck.sh - reads HTTP status of /health.txt, logs date and result.
# Exit 0 if status is 200, otherwise exit 1.

URL="${1:-http://localhost/health.txt}"
LOG="$HOME/logs/healthcheck.log"
mkdir -p "$(dirname "$LOG")"

if ! command -v curl >/dev/null 2>&1; then
    echo "Error: curl is not installed" >&2
    exit 2
fi

CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL")
NOW=$(date '+%Y-%m-%d %H:%M:%S')

if [ "$CODE" = "200" ]; then
    echo "$NOW OK (HTTP $CODE)" >> "$LOG"
    exit 0
else
    echo "$NOW FAIL (HTTP $CODE)" >> "$LOG"
    echo "Error: health check failed, HTTP code $CODE for $URL" >&2
    exit 1
fi
