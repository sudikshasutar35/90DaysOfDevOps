# Day 19 - Shell Scripting Project

## Overview

Completed a Linux shell scripting project focused on log rotation, backup automation, Cron scheduling and system health monitoring.

## Tasks Completed

### 1. Log Rotation

Created `log_rotate.sh` to compress log files older than 7 days and delete compressed files older than 30 days.

```bash
./log_rotate.sh ~/day-19/sample-logs
```

Tested log compression and automatic deletion using sample log files.

### 2. Backup Automation

Created `backup.sh` to generate timestamped `.tar.gz` backups, verify archives and delete backups older than 14 days.

```bash
./backup.sh ~/day-19/source-data ~/day-19/backups
```

Tested backup creation, archive verification and old backup cleanup.

### 3. Cron Scheduling

Learned Cron syntax and checked the Cron service status.

```bash
crontab -l
systemctl status cron --no-pager
```

Prepared example schedules for log rotation, weekly backups, health checks and maintenance automation.

### 4. Maintenance Automation

Created `maintenance.sh` to execute log rotation and backup scripts automatically.

```bash
./maintenance.sh
```

Recorded execution details in `/var/log/maintenance.log` and verified the output.

### 5. System Health Check

Created `health_check.sh` to monitor system uptime, disk usage and memory usage.

```bash
./health_check.sh
```

Saved the results in `/var/log/health_check.log`.

## Validation

Verified all four scripts using:

```bash
bash -n log_rotate.sh backup.sh maintenance.sh health_check.sh
```

All scripts passed the syntax check and the project tasks were tested successfully.

## Key Learnings

- Bash scripting and automation
- Log rotation and compression
- Backup creation using tar
- Cron scheduling
- Linux system monitoring
- Script execution and logging

## Conclusion

Successfully completed Day 19 by building a Linux shell scripting project for automated system maintenance.