#!/bin/bash

# Use the URL passed as an argument, or default to https://www.google.com
URL="${1:-https://www.google.com}"
LOG_FILE="app_health.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Send HTTP request and capture only the status code (timeout after 10 seconds)
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

# Evaluate HTTP status code (200-299 indicates healthy/UP)
if [ "$STATUS_CODE" -ge 200 ] && [ "$STATUS_CODE" -lt 300 ]; then
    echo "[$TIMESTAMP] UP   | $URL is functioning properly (HTTP Status: $STATUS_CODE)" | tee -a "$LOG_FILE"
else
    echo "[$TIMESTAMP] DOWN | $URL is unavailable or returning an error (HTTP Status: $STATUS_CODE)" | tee -a "$LOG_FILE"
fi
