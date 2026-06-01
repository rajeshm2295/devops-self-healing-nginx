#!/bin/bash

# Define variables
CONTAINER="my-devops-container"
LOG_FILE="$HOME/devops_project/monitor.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Check if container is running
if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER}$"; then
    echo "[$TIMESTAMP] INFO: Stopping container $CONTAINER..." >> "$LOG_FILE"

    docker stop "$CONTAINER" >> "$LOG_FILE" 2>&1

    if [ $? -eq 0 ]; then
        echo "[$TIMESTAMP] SUCCESS: Container stopped successfully." >> "$LOG_FILE"
    else
        echo "[$TIMESTAMP] ERROR: Failed to stop container." >> "$LOG_FILE"
    fi
else
    echo "[$TIMESTAMP] INFO: Container is already stopped." >> "$LOG_FILE"
fi
