#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/linux-$TIMESTAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
