#!/bin/bash

# Check for directory argument
if [ -z "$1" ]; then
    echo "Error: No directory provided."
    echo "Usage: ./directory_watcher.sh <directory> <logfile>"
    exit 1
fi

# Check for log file argument
if [ -z "$2" ]; then
    echo "Error: No log file provided."
    echo "Usage: ./directory_watcher.sh <directory> <logfile>"
    exit 1
fi

WATCH_DIR="$1"
LOG_FILE="$2"

# Validate directory
if [ ! -d "$WATCH_DIR" ]; then
    echo "Error: $WATCH_DIR is not a valid directory."
    exit 1
fi

echo "Watching directory: $WATCH_DIR"
echo "Logging to: $LOG_FILE"

# MAIN WATCHER LOOP
inotifywait -m -r -e create -e delete -e modify -e move "$WATCH_DIR" | while read path action file; do
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "$timestamp  $action  $file  ($path)" >> "$LOG_FILE"
done
