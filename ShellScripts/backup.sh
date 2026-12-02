#!/bin/bash
# Author: Animay Roy (Roll No: 2601730288)
# Description: Creates a timestamped compressed backup of a folder.

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Folder '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
  SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
  echo "Backup successful! File: $BACKUP_FILE | Size: $SIZE"
  echo "[$TIMESTAMP] SUCCESS: Backed up $SOURCE_DIR to $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Backup failed."
  echo "[$TIMESTAMP] FAILED: Could not back up $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
