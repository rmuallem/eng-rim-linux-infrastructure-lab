#!/bin/bash

LOG_FILE="$HOME/health-check.log"

{
    echo "=============================="
    echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"

    if systemctl is-active --quiet nginx; then
        echo "Nginx: RUNNING"
    else
        echo "Nginx: NOT RUNNING"
    fi

    echo "Disk Usage:"
    df -h /

    echo "=============================="
} >> "$LOG_FILE" 2>&1
