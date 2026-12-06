#!/bin/bash
# Author: Vardaan (Roll No: 2601060034)
# Description: Creates a timestamped .tar.gz backup of a source folder into a destination directory.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

SOURCE_DIR="${1:-$REPO_DIR/Portfolio}"
DEST_DIR="${2:-$HOME/backups}"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist." >&2
    exit 1
fi

mkdir -p "$DEST_DIR" || {
    echo "Error: Failed to create destination directory '$DEST_DIR'." >&2
    exit 1
}

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
FOLDER_NAME="$(basename "$SOURCE_DIR")"
ARCHIVE_NAME="${FOLDER_NAME}_backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$DEST_DIR/$ARCHIVE_NAME"

if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$FOLDER_NAME"; then
    echo "Backup created successfully: $ARCHIVE_PATH"
    exit 0
else
    echo "Error: Backup failed for '$ARCHIVE_NAME'." >&2
    exit 1
fi
