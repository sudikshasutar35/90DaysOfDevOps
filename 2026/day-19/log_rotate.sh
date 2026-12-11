
#!/bin/bash

if [ -z "$1" ]; then
    echo "Error: Please provide a log directory."
    exit 1
fi

LOG_DIR="$1"

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist: $LOG_DIR"
    exit 1
fi

compressed=0
deleted=0

while IFS= read -r -d '' file; do
    if gzip -- "$file"; then
        ((compressed++))
    fi
done < <(find "$LOG_DIR" -maxdepth 1 -type f -name "*.log" -mtime +7 -print0)

while IFS= read -r -d '' file; do
    if rm -- "$file"; then
        ((deleted++))
    fi
done < <(find "$LOG_DIR" -maxdepth 1 -type f -name "*.gz" -mtime +30 -print0)

echo "Log rotation completed."
echo "Files compressed: $compressed"
echo "Files deleted: $deleted"
