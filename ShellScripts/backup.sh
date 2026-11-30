#!/bin/bash
# Author: Animay Roy
# Description: Automated Directory Backup Utility (CSE103)

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="${1%/}"
[ -z "$SOURCE_FOLDER" ] && SOURCE_FOLDER="/"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Directory '$SOURCE_FOLDER' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILENAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILENAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

if tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")" 2>/dev/null; then
    BACKUP_SIZE=$(ls -lh "$BACKUP_PATH" | awk '{print $5}')

    echo "=============================================================================="
    echo " BACKUP SUCCESSFUL"
    echo " Archive Name : $BACKUP_FILENAME"
    echo " File Size    : $BACKUP_SIZE"
    echo " Destination  : $BACKUP_PATH"
    echo "=============================================================================="

    LOG_TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$LOG_TIMESTAMP] SUCCESS: Created $BACKUP_FILENAME ($BACKUP_SIZE) for directory '$SOURCE_FOLDER'" >> "$LOG_FILE"
    exit 0
else
    echo "Error: Failed to create backup archive for '$SOURCE_FOLDER'."
    LOG_TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$LOG_TIMESTAMP] ERROR: Failed to create backup for directory '$SOURCE_FOLDER'" >> "$LOG_FILE"
    exit 2
fi
