#!/bin/bash

LIST_FILE="computers.txt"
OUTPUT_LOG="ping_results.log"

if [ ! -f "$LIST_FILE" ]; then
    echo "Missing file: $LIST_FILE"
    exit 1
fi

> "$OUTPUT_LOG"

while IFS= read -r computer; do
    if [ -n "$computer" ]; then
        echo "Checking connectivity for $computer..."
        if ping -c 1 -W 2 "$computer" &> /dev/null; then
            echo "$(date '+%Y-%m-%d %H:%M:%S') - $computer responded successfully" >> "$OUTPUT_LOG"
        else
            echo "$(date '+%Y-%m-%d %H:%M:%S') - $computer did not respond" >> "$OUTPUT_LOG"
        fi
    fi
done < "$LIST_FILE"

echo "Connectivity check complete. Results saved in $OUTPUT_LOG"
