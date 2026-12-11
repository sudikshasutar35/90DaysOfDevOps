
#!/bin/bash

LOG_FILE="/var/log/maintenance.log"

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_message "===== Maintenance Started ====="

log_message "Starting log rotation..."
if /root/day-19/log_rotate.sh /root/day-19/sample-logs 2>&1 | tee -a "$LOG_FILE"; then
    log_message "Log rotation completed."
else
    log_message "Log rotation failed."
fi

log_message "Starting server backup..."
if /root/day-19/backup.sh /root/day-19/source-data /root/day-19/backups 2>&1 | tee -a "$LOG_FILE"; then
    log_message "Backup completed."
else
    log_message "Backup failed."
fi

log_message "===== Maintenance Finished ====="
