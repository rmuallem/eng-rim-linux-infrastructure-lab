#!/bin/bash

BACKUP_DIR="/home/rim/backups/nginx"
DATE=$(date '+%Y-%m-%d_%H-%M-%S')
BACKUP_FILE="$BACKUP_DIR/nginx-backup-$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

umask 077

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" -C / etc/nginx var/www/html; then
    echo "$(date) SUCCESS: Backup created: $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "$(date) ERROR: Backup failed" >> "$LOG_FILE"
    exit 1
fi
