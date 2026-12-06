#!/bin/bash

LOG_FILE="$HOME/health-check.log"

ALERT_FILE="$HOME/alerts.log"

{
    echo "=============================="
    echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"

    if systemctl is-active --quiet nginx; then
        echo "Nginx: RUNNING"

else
    echo "Nginx: NOT RUNNING"
    echo "$(date '+%Y-%m-%d %H:%M:%S') CRITICAL: Nginx is not running" >> "$ALERT_FILE"
fi

    echo "Disk Usage:"
    df -h /
    DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISK_USAGE" -ge 80 ]; then

        echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: Disk usage is ${DISK_USAGE}%" >> "$ALERT_FILE"
    fi

    echo "=============================="
} >> "$LOG_FILE" 2>&1
