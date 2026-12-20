#!/bin/bash
# backup.sh - creates a timestamped tar.gz of the site folder in ~/backups
# and keeps only the last 3 backups. Exits with an error if the backup fails.

SITE="$HOME/portfolio/site"
DEST="$HOME/backups"

if [ ! -d "$SITE" ]; then
    echo "Error: site folder not found: $SITE" >&2
    exit 1
fi

mkdir -p "$DEST" || { echo "Error: cannot create $DEST" >&2; exit 1; }

FILE="$DEST/site_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FILE" -C "$(dirname "$SITE")" "$(basename "$SITE")" \
    || { echo "Error: backup failed" >&2; exit 2; }

# keep only the newest 3 backups
ls -1t "$DEST"/site_*.tar.gz | tail -n +4 | xargs -r rm --

echo "Backup created: $FILE"
exit 0
