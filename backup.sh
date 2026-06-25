#!/bin/bash

# Define where to save the backup and what to name it
BACKUP_DIR="$HOME/backups"
TIMESTAMP=$(date +%Y-%m-%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/nginx_backup_$TIMESTAMP.tar.gz"

# Create the backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Archive and compress the Nginx folder
tar -czf "$BACKUP_FILE" /etc/nginx

echo "Backup successfully created at: $BACKUP_FILE"
