#!/bin/bash
# Author: Garima

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

mkdir -p ~/DeveloperPortfolio_Backups

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
filename="backup_$timestamp.tar.gz"

tar -czf ~/DeveloperPortfolio_Backups/"$filename" -C "$(dirname "$1")" "$(basename "$1")"

if [ $? -eq 0 ]; then
    size=$(du -h ~/DeveloperPortfolio_Backups/"$filename" | cut -f1)
    echo "Backup successful: $filename"
    echo "Backup size: $size"
    echo "$timestamp - Backup successful: $filename" >> ~/DeveloperPortfolio_Backups/backup.log
else
    echo "Backup failed"
    echo "$timestamp - Backup failed" >> ~/DeveloperPortfolio_Backups/backup.log
    exit 1
fi
