#!/bin/bash

# --- Configuration ---
# Set the disk usage threshold (in percentage).
# The script will trigger a warning if the usage is GREATER than this value.
THRESHOLD=80

# Set the filesystem to monitor.
# "/" is the root filesystem, which is usually what you want to monitor.
FILESYSTEM="/"

# --- Script Logic ---
# Get the current disk usage percentage for the specified filesystem.
# - 'df $FILESYSTEM' gets the disk information.
# - 'tail -n 1' gets the last line of the output (the data line).
# - 'awk '{print $5}' removes the percentage sign from the usage value.
CURRENT_USAGE=$(df $FILESYSTEM | tail -n 1 | awk '{print $5}' | sed 's/%//')

# Check if the current usage exceeds the threshold.
if [ "$CURRENT_USAGE" -gt "$THRESHOLD" ]; then
  # If usage is over the threshold, print a warning message with the date and time.
  # This message will be captured by cron and can be logged to a file.
  echo "$(date "+%Y-%m-%d %H:%M:%S") - WARNING: Disk usage on '$FILESYSTEM' is at ${CURRENT_USAGE}%, which is above the ${THRESHOLD}% threshold."
fi

