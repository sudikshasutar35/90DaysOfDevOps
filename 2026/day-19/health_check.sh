
#!/bin/bash

LOG_FILE="/var/log/health_check.log"

echo "===== System Health Check: $(date '+%Y-%m-%d %H:%M:%S') =====" | tee -a "$LOG_FILE"

echo "System Uptime:" | tee -a "$LOG_FILE"
uptime | tee -a "$LOG_FILE"

echo "Disk Usage:" | tee -a "$LOG_FILE"
df -h / | tee -a "$LOG_FILE"

echo "Memory Usage:" | tee -a "$LOG_FILE"
free -h | tee -a "$LOG_FILE"

echo "===== Health Check Completed =====" | tee -a "$LOG_FILE"
echo | tee -a "$LOG_FILE"
