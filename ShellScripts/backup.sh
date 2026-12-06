#!/bin/bash
# Author: Deepak Singh Chauhan
# Roll Number: 2601010055
# Purpose: Create a compressed folder backup

if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully: $(basename "$BACKUP_FILE")"
    echo "Backup size: $SIZE"
    echo "$(date): SUCCESS - $(basename "$BACKUP_FILE") - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$(date): FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
