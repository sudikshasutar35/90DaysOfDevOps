
#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_directory> <backup_destination>"
    exit 1
fi

SOURCE_DIR="$1"
BACKUP_DIR="$2"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR" || exit 1

DATE=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="backup-$DATE.tar.gz"

if tar -czf "$BACKUP_DIR/$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    if tar -tzf "$BACKUP_DIR/$ARCHIVE" > /dev/null; then
        echo "Backup created successfully!"
        echo "Archive: $ARCHIVE"
        du -h "$BACKUP_DIR/$ARCHIVE"
    else
        echo "Error: Archive verification failed."
        exit 1
    fi
else
    echo "Error: Backup creation failed."
    exit 1
fi

find "$BACKUP_DIR" -maxdepth 1 -type f -name "backup-*.tar.gz" -mtime +14 -delete

echo "Old backups cleanup completed."
