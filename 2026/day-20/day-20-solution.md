
# Day 20 – Log Analyzer and Report Generator

## Project Overview

Created a Bash script to analyze log files, identify errors, display critical events, find the most common error messages, and generate a daily summary report.

## Files

- `log_analyzer.sh` – Main log analysis script.
- `sample_log.log` – Sample log file containing 30 log entries.
- `log_report_2026-12-11.txt` – Generated analysis report.
- `archive/` – Stores processed log files.

## Features

1. Validates the log file path and checks whether the file exists and is readable.
2. Counts lines containing `ERROR` or `Failed`.
3. Displays `CRITICAL` events with their line numbers.
4. Finds the top 5 most common ERROR messages.
5. Generates a daily report containing:
   - Analysis date
   - Log file name
   - Total lines processed
   - Total error count
   - Top 5 error messages
   - Critical events
6. Archives the processed log file into the `archive/` directory.

## Sample Execution

Command:

```bash
bash log_analyzer.sh sample_log.log
```

Sample Output:

```text
Log file validated successfully: sample_log.log

--- Error Summary ---
Total Error Count: 20

--- Critical Events ---
Line 6: CRITICAL Disk space below threshold
Line 13: CRITICAL Database connection lost
Line 23: CRITICAL Server overheating

--- Top 5 Error Messages ---
5 Connection timed out
4 Permission denied
4 File not found
2 Out of memory
2 Disk I/O error

Summary report generated successfully:
log_report_2026-12-11.txt

Log file archived successfully:
archive/sample_log.log
```

## Commands and Tools Used

- `grep` – Search for ERROR, Failed, and CRITICAL entries.
- `awk` – Extract error messages.
- `sort` – Sort error messages.
- `uniq -c` – Count duplicate error messages.
- `head` – Display the top 5 errors.
- `wc -l` – Count total log lines.
- `sed` – Format critical event output.
- `basename` – Extract the log file name.
- `mkdir` – Create the archive directory.
- `mv` – Move processed log files.
- `cat` – Generate the report file.

## Key Learnings

1. Learned how to process and analyze log files using Bash scripting.
2. Practiced combining Linux commands such as grep, awk, sort, and uniq using pipelines.
3. Learned how to generate automated reports and archive processed log files.

## Validation

- Tested missing command-line arguments.
- Tested invalid log file paths.
- Verified error count and critical event line numbers.
- Verified top 5 error messages.
- Checked generated report contents.
- Verified log file archiving.
- Validated script syntax using `bash -n`.

## Conclusion

Successfully completed the Day 20 Log Analyzer project using Bash scripting and Linux command-line tools.
