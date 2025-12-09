#!/bin/bash

DEST_DIR="$HOME/backup_store"
DATESTAMP=$(date +"%Y%m%d_%H%M%S")
OUTPUT_FILE="$DEST_DIR/home_snapshot_$DATESTAMP.tar.gz"

mkdir -p "$DEST_DIR"

echo "Initiating backup of home directory..."

tar -czf "$OUTPUT_FILE" --exclude="$DEST_DIR" "$HOME" 2>/dev/null

if [ -f "$OUTPUT_FILE" ]; then
    echo "Backup successful: $OUTPUT_FILE"
    echo "Archive size: $(du -h "$OUTPUT_FILE" | cut -f1)"
else
    echo "Backup process failed!"
    exit 1
fi

echo "Purging archives older than 7 days..."
REMOVED=$(find "$DEST_DIR" -type f -name "home_snapshot_*.tar.gz" -mtime +7 -delete -print | wc -l)
echo "Removed $REMOVED outdated backup(s)"
echo "Process complete!"
