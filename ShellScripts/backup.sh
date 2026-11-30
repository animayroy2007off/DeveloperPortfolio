#!/bin/bash
# ==============================================================================
# Script Name: backup.sh
# Description: Automated Directory Archiving & Backup Utility
# Author: Animay Roy
# Roll Number: 2026CSF042
# Program: B.Tech Computer Science & Engineering (1st Year, Semester 1)
# Course: Computer Systems Fundamentals (CO2 - Capstone)
# ==============================================================================

# 1. Check that an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

# 2. Check that the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Directory '$SOURCE_FOLDER' does not exist."
    exit 1
fi

# Define backup destination directory and ensure it exists
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate current timestamp for unique archive naming
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILENAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILENAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

# 3. Create compressed tar.gz archive
tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")" 2>/dev/null

# Verify exit status of tar
if [ $? -eq 0 ]; then
    # Calculate file size in human-readable format
    BACKUP_SIZE=$(ls -lh "$BACKUP_PATH" | awk '{print $5}')
    
    # 4. Print success message showing backup filename and size
    echo "=============================================================================="
    echo " BACKUP SUCCESSFUL"
    echo " Archive Name : $BACKUP_FILENAME"
    echo " File Size    : $BACKUP_SIZE"
    echo " Destination  : $BACKUP_PATH"
    echo "=============================================================================="

    # 5. Append one log line to ~/DeveloperPortfolio_Backups/backup.log
    LOG_TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$LOG_TIMESTAMP] SUCCESS: Created $BACKUP_FILENAME ($BACKUP_SIZE) for directory '$SOURCE_FOLDER'" >> "$LOG_FILE"
    exit 0
else
    echo "Error: Failed to create backup archive for '$SOURCE_FOLDER'."
    LOG_TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$LOG_TIMESTAMP] ERROR: Failed to create backup for directory '$SOURCE_FOLDER'" >> "$LOG_FILE"
    exit 2
fi
