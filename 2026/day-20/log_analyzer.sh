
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
