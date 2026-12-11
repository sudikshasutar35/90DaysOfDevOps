# Day 20 – Log Analyzer and Report Generator

## Objective

Create a Bash script to analyze log files, identify errors, display critical events, find the top 5 common error messages, generate a summary report, and archive processed log files.

## Task 1: Validate Log File

- Accept log file path as a command-line argument.
- Check whether the argument is provided.
- Verify that the file exists and is readable.
- Display an error message for invalid input.

**Commands used:** `if`, `-z`, `-f`, `-r`

## Task 2: Count ERROR and Failed Messages

Used `grep -Ec` to count all log lines containing `ERROR` or `Failed`.

```bash
ERROR_COUNT=$(grep -Ec 'ERROR|Failed' "$LOG_FILE")
```

**Sample Output:**
```text
--- Error Summary ---
Total Error Count: 20
```

## Task 3: Display Critical Events

Used `grep -n` to identify CRITICAL events and display their line numbers.

```bash
grep -n "CRITICAL" "$LOG_FILE" | while IFS=: read -r LINE_NUMBER MESSAGE
do
    echo "Line $LINE_NUMBER: $MESSAGE"
done
```

**Sample Output:**
```text
Line 6: 2026-12-11 08:20:10 CRITICAL Disk space below threshold
Line 13: 2026-12-11 09:05:15 CRITICAL Database connection lost
Line 23: 2026-12-11 09:55:15 CRITICAL Server overheating
```

## Task 4: Find Top 5 Most Common ERROR Messages

Used `grep`, `awk`, `sort`, `uniq -c`, and `head` to extract and count frequently occurring error messages.

```bash
TOP_ERRORS=$(grep "ERROR" "$LOG_FILE" | \
awk '{$1=""; $2=""; $3=""; sub(/^[[:space:]]+/, ""); print}' | \
sort | uniq -c | sort -rn | head -5)
```

**Sample Output:**
```text
5 Connection timed out
4 Permission denied
4 File not found
2 Out of memory
2 Disk I/O error
```

## Task 5: Generate Summary Report

Generated a daily report using the `date`, `basename`, `wc`, and `cat` commands.

The report contains:

- Date of analysis
- Log file name
- Total lines processed
- Total error count
- Top 5 error messages
- Critical events with line numbers

**Generated Report:** `log_report_2026-12-11.txt`

**Sample Report Output:**
```text
========================================
       DAILY LOG ANALYSIS REPORT
========================================

Date of Analysis: 2026-12-11
Log File Name: sample_log.log

--- General Summary ---
Total Lines Processed: 30
Total Error Count: 20

--- Top 5 Error Messages ---
      5 Connection timed out
      4 Permission denied
      4 File not found
      2 Out of memory
      2 Disk I/O error

--- Critical Events ---
Line 6: 2026-12-11 08:20:10 CRITICAL Disk space below threshold
Line 13: 2026-12-11 09:05:15 CRITICAL Database connection lost
Line 23: 2026-12-11 09:55:15 CRITICAL Server overheating

========================================
          END OF REPORT
========================================
```

## Task 6: Archive Processed Log File

Created an archive directory and moved the processed log file into it.

```bash
mkdir -p archive
mv "$LOG_FILE" archive/
```

**Verified Output:**
```text
Log file archived successfully: archive/sample_log.log
```

## Complete Script – log_analyzer.sh

```bash
#!/bin/bash

# Check if log file argument is provided
if [ -z "$1" ]; then
    echo "Error: Please provide a log file path."
    echo "Usage: $0 <log_file>"
    exit 1
fi

LOG_FILE="$1"

# Check if log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' does not exist."
    exit 1
fi

# Check if log file is readable
if [ ! -r "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' is not readable."
    exit 1
fi

echo "Log file validated successfully: $LOG_FILE"

# Task 2: Count ERROR and Failed messages
ERROR_COUNT=$(grep -Ec 'ERROR|Failed' "$LOG_FILE")

echo ""
echo "--- Error Summary ---"
echo "Total Error Count: $ERROR_COUNT"

# Task 3: Display Critical Events
echo ""
echo "--- Critical Events ---"

grep -n "CRITICAL" "$LOG_FILE" | while IFS=: read -r LINE_NUMBER MESSAGE
do
    echo "Line $LINE_NUMBER: $MESSAGE"
done

# Task 4: Find Top 5 Most Common Error Messages
TOP_ERRORS=$(grep "ERROR" "$LOG_FILE" | \
awk '{$1=""; $2=""; $3=""; sub(/^[[:space:]]+/, ""); print}' | \
sort | uniq -c | sort -rn | head -5)

echo ""
echo "--- Top 5 Error Messages ---"
echo "$TOP_ERRORS"

# Task 5: Generate Summary Report
REPORT_DATE=$(date +%Y-%m-%d)
REPORT_FILE="log_report_${REPORT_DATE}.txt"

LOG_NAME=$(basename "$LOG_FILE")
TOTAL_LINES=$(wc -l < "$LOG_FILE")

CRITICAL_EVENTS=$(grep -n "CRITICAL" "$LOG_FILE" | sed 's/:/: /; s/^/Line /')

cat > "$REPORT_FILE" <<EOF
========================================
       DAILY LOG ANALYSIS REPORT
========================================

Date of Analysis: $REPORT_DATE
Log File Name: $LOG_NAME

--- General Summary ---
Total Lines Processed: $TOTAL_LINES
Total Error Count: $ERROR_COUNT

--- Top 5 Error Messages ---
$TOP_ERRORS

--- Critical Events ---
$CRITICAL_EVENTS

========================================
          END OF REPORT
========================================
EOF

echo ""
echo "Summary report generated successfully: $REPORT_FILE"

# Task 6: Archive Processed Log File
mkdir -p archive

mv "$LOG_FILE" archive/

echo ""
echo "Log file archived successfully: archive/$(basename "$LOG_FILE")"
```

## Testing and Validation

The following test cases were successfully executed:

1. Executed script without providing a log file argument.
2. Tested with a non-existing log file.
3. Verified the total error count (20).
4. Verified all CRITICAL events and line numbers.
5. Verified the top 5 common error messages.
6. Checked the generated summary report.
7. Verified the archive directory and processed log file.
8. Validated script syntax using:

```bash
bash -n log_analyzer.sh
```

## Commands and Tools Used

- `grep` – Search log patterns and count matching entries.
- `awk` – Extract error messages.
- `sort` – Sort error messages.
- `uniq -c` – Count duplicate messages.
- `head` – Display top 5 results.
- `wc -l` – Count total lines.
- `sed` – Format critical events.
- `basename` – Extract file name.
- `mkdir` – Create archive directory.
- `mv` – Move processed log files.
- `cat` – Generate report.
- `date` – Get current date.

## Key Learnings

1. Learned how to validate command-line arguments and analyze log files using Bash scripting.
2. Practiced combining Linux commands using pipelines to filter, sort, and count log entries.
3. Understood how to automate report generation and archive processed files.

## Conclusion

Successfully completed Day 20 – Log Analyzer and Report Generator.

This project provided practical experience with Bash scripting, Linux commands, log analysis, report generation, and file management.

**Challenge:** 90 Days of DevOps  
**Day:** 20  
**Topic:** Log Analyzer and Report Generator