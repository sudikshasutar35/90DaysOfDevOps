
# Day 21 – Shell Scripting Cheat Sheet

**Challenge:** 90 Days of DevOps
**Task:** Build Your Own Reference Guide
**Category:** Shell Scripting

A practical quick-reference guide covering Bash scripting basics, operators, loops, functions, text processing, real-world commands, and debugging.

---

## Task 1 – Basics

### 1. Shebang
Specifies the interpreter used to execute the script.

```bash
#!/bin/bash
```

### 2. Running a Script

```bash
chmod +x script.sh
./script.sh
bash script.sh
```

### 3. Comments
Comments are ignored by the shell.

```bash
# Single-line comment
NAME="DevOps"  # Inline comment
```

### 4. Variables
Variables store and reuse values. Do not add spaces around `=`.

```bash
NAME="Sudiksha"
echo "$NAME"
echo '$NAME'
```

### 5. User Input

```bash
read -p "Enter name: " NAME
echo "Hello, $NAME"
```

### 6. Command-Line Arguments

| Argument | Description |
|---|---|
| `$0` | Script name |
| `$1` | First argument |
| `$2` | Second argument |
| `$#` | Number of arguments |
| `$@` | All arguments |
| `$?` | Previous command exit status |

```bash
#!/bin/bash
echo "Script: $0"
echo "First argument: $1"
echo "Total arguments: $#"
echo "All arguments: $@"
echo "Previous command exit status: $?"
```

---

## Task 2 – Operators and Conditionals

### 1. String Comparisons

| Operator | Description |
|---|---|
| `=` | Equal |
| `!=` | Not equal |
| `-z` | String is empty |
| `-n` | String is not empty |

```bash
[ "$A" = "$B" ]
[ "$A" != "$B" ]
[ -z "$A" ]
[ -n "$A" ]
```

### 2. Integer Comparisons

| Operator | Description |
|---|---|
| `-eq` | Equal |
| `-ne` | Not equal |
| `-lt` | Less than |
| `-gt` | Greater than |
| `-le` | Less than or equal |
| `-ge` | Greater than or equal |

```bash
[ "$AGE" -ge 18 ]
[ "$NUM" -lt 10 ]
```

### 3. File Test Operators

| Operator | Description |
|---|---|
| `-f` | Regular file exists |
| `-d` | Directory exists |
| `-e` | File or directory exists |
| `-r` | Readable |
| `-w` | Writable |
| `-x` | Executable |
| `-s` | Non-empty file |

```bash
if [ -f "file.txt" ]; then
    echo "File exists"
fi
```

### 4. If, Elif, Else

```bash
if [ "$AGE" -ge 18 ]; then
    echo "Adult"
elif [ "$AGE" -gt 0 ]; then
    echo "Minor"
else
    echo "Invalid age"
fi
```

### 5. Logical Operators

| Operator | Description |
|---|---|
| `&&` | AND |
| `||` | OR |
| `!` | NOT |

```bash
[ "$AGE" -ge 18 ] && echo "Eligible"
[ -f file.txt ] || echo "File missing"
```

### 6. Case Statement

```bash
case "$CHOICE" in
    1) echo "Start" ;;
    2) echo "Stop" ;;
    3) echo "Restart" ;;
    *) echo "Invalid choice" ;;
esac
```

---

## Task 3 – Loops

### 1. For Loop – List Based

```bash
for item in Apple Mango Banana; do
    echo "$item"
done
```

### 2. For Loop – C Style

```bash
for ((i=1; i<=5; i++)); do
    echo "$i"
done
```

### 3. While Loop

```bash
i=1
while [ "$i" -le 5 ]; do
    echo "$i"
    ((i++))
done
```

### 4. Until Loop

```bash
i=1
until [ "$i" -gt 5 ]; do
    echo "$i"
    ((i++))
done
```

### 5. Loop Control

```bash
break       # Exit the loop
continue    # Skip current iteration
```

### 6. Loop Through Files

```bash
for file in *.log; do
    if [ -f "$file" ]; then
        echo "$file"
    fi
done
```

### 7. Loop Through File Lines

```bash
while IFS= read -r line; do
    echo "$line"
done < input.txt
```

---

## Task 4 – Functions

### 1. Define and Call a Function

```bash
greet() {
    echo "Hello, DevOps!"
}

greet
```

### 2. Function with Arguments

```bash
welcome() {
    echo "Welcome, $1!"
}

welcome "Sudiksha"
```

### 3. Function with Multiple Arguments

```bash
add() {
    local result=$(($1 + $2))
    echo "Sum: $result"
}

add 10 20
```

### 4. Local Variables

```bash
calculate() {
    local result=100
    echo "$result"
}

calculate
```

### 5. Return Status

```bash
check_status() {
    return 0
}

check_status
echo "Exit status: $?"
```

### 6. Capture Function Output

```bash
get_name() {
    echo "DevOps"
}

NAME=$(get_name)
echo "$NAME"
```

**Note:** `return` sends an exit status (0–255), while `echo` prints output that can be captured.

---

## Task 5 – Text Processing Commands

### 1. Grep – Search Text

```bash
grep "error" app.log
grep -i "error" app.log
grep -n "error" app.log
grep -c "error" app.log
grep -v "error" app.log
grep -r "error" .
grep -E "error|warning" app.log
```

### 2. Awk – Process Columns

```bash
awk '{print $1}' file.txt
awk '{print $1, $2}' file.txt
awk -F: '{print $1}' /etc/passwd
awk 'BEGIN {print "Start"} {print $1} END {print "Done"}' file.txt
```

`$1`, `$2` refer to fields. `-F` sets the field separator.

### 3. Sed – Edit Text

```bash
sed 's/old/new/g' file.txt
sed -n '1,5p' file.txt
sed '/error/d' file.txt
sed -i 's/old/new/g' file.txt
```

**Note:** `sed -i` changes the original file. Keep a backup if needed.

### 4. Cut – Extract Columns

```bash
cut -d: -f1 /etc/passwd
cut -d, -f2 data.csv
```

### 5. Sort and Uniq

```bash
sort names.txt
sort -n numbers.txt
sort -r names.txt
sort file.txt | uniq
sort file.txt | uniq -c
```

`uniq` detects adjacent duplicate lines. Use `sort` first when duplicates may be separated.

### 6. Tr – Translate or Delete Characters

```bash
echo "hello" | tr 'a-z' 'A-Z'
echo "hello 123" | tr -d '0-9'
```

### 7. Wc – Count

```bash
wc -l file.txt
wc -w file.txt
wc -c file.txt
```

### 8. Head and Tail

```bash
head -n 5 file.txt
tail -n 5 file.txt
tail -f app.log
```

Press `Ctrl + C` to stop live monitoring.

---

## Task 6 – Real-world Shell One-liners

### 1. Check Disk Usage

```bash
df -h
```

### 2. Find Large Files (over 10 MB)

```bash
find . -type f -size +10M -print
```

### 3. Count Lines in Log Files

```bash
wc -l *.log
```

### 4. Search Errors in Logs

```bash
grep -in "error" *.log
```

### 5. Check Running Services

```bash
systemctl is-active nginx
```

### 6. Monitor Logs Live

```bash
tail -f app.log
```

### 7. Find Files Older Than 7 Days

```bash
find . -type f -mtime +7 -print
```

Review the results before considering deletion.

### 8. Check Memory Usage

```bash
free -h
```

### 9. Check Directory Sizes

```bash
du -sh */
```

### 10. Check Current User

```bash
whoami
```

---

## Task 7 – Error Handling and Debugging

### 1. Check Exit Status

```bash
some_command
echo $?
```

`0` usually means success. Non-zero indicates failure or another status.

### 2. Exit a Script

```bash
exit 0    # Successful completion
```

```bash
exit 1    # Exit with an error status
```

### 3. Stop on Errors

```bash
set -e
```

Stops the script when an eligible command fails.

### 4. Detect Undefined Variables

```bash
set -u
```

Treats unset variables as errors.

### 5. Check Pipeline Errors

```bash
set -o pipefail
```

Detects failures in a pipeline instead of checking only the last command.

### 6. Enable Debugging

```bash
set -x
```

Displays commands as they execute.

```bash
set +x
```

Disables debugging output.

### 7. Run Script in Debug Mode

```bash
bash -x script.sh
```

### 8. Trap and Cleanup

```bash
cleanup() {
    echo "Cleaning up..."
}

trap cleanup EXIT
```

### 9. Strict Mode

```bash
set -euo pipefail
```

Combines common safeguards for errors, unset variables, and pipeline failures.

---

## Task 8 – Quick Reference Table

| Topic | Key Syntax | Example |
|---|---|---|
| Shebang | `#!/bin/bash` | `#!/bin/bash` |
| Variable | `VAR="value"` | `NAME="DevOps"` |
| Argument | `$1`, `$2` | `./script.sh arg1` |
| User Input | `read VAR` | `read NAME` |
| If | `if [ condition ]; then` | `if [ -f file ]; then` |
| For Loop | `for i in list; do` | `for i in 1 2 3; do` |
| While Loop | `while [ condition ]; do` | `while [ "$i" -le 5 ]; do` |
| Function | `name() { ... }` | `greet() { echo "Hi"; }` |
| Grep | `grep pattern file` | `grep -i "error" log.txt` |
| Awk | `awk '{print $1}' file` | `awk -F: '{print $1}' /etc/passwd` |
| Sed | `sed 's/old/new/g' file` | `sed 's/foo/bar/g' config.txt` |
| Cut | `cut -d: -f1 file` | `cut -d, -f2 data.csv` |
| Sort | `sort file` | `sort -n numbers.txt` |
| Uniq | `uniq -c` | `sort file.txt \| uniq -c` |
| Exit Code | `$?` | `echo $?` |
| Debugging | `set -x` | `bash -x script.sh` |
| File Test | `-f`, `-d`, `-e` | `[ -f file.txt ]` |
| Case | `case "$VAR" in` | `case "$CHOICE" in` |

---

## Practical Work Completed

The following practical exercises were tested in the Killercoda Ubuntu terminal:

- **Task 2:** String and numeric comparisons, file tests, conditional statements, logical operators, and case statement.
- **Task 3:** For loops, while and until loops, break, continue, file iteration, and reading file lines.
- **Task 4:** Function definitions, arguments, local variables, return status, and captured output.
- **Task 5:** Grep, awk, sed, cut, sort, uniq, tr, wc, head, and tail.
- **Task 6:** Disk usage, large-file search, log counts and search, service status, live monitoring, old-file search, memory usage, directory sizes, and current user.
- **Task 7:** Exit codes, set -e, set -u, pipefail, debug tracing, and EXIT trap cleanup.

**Environment:** Killercoda Ubuntu
**Reference:** 90 Days of DevOps – Day 21
