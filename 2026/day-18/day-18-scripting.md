# Day 18 – Shell Scripting: Functions & Intermediate Concepts

## Introduction

On Day 18 of #90DaysOfDevOps, I learned how to write reusable shell scripts using functions, understand strict mode, work with local and global variables, and build a system information reporter.

---

## Task 1: Basic Functions

**File:** `functions.sh`

### Code

```bash
#!/bin/bash

# Function to greet a person
greet() {
    echo "Hello, $1!"
}

# Function to add two numbers
add() {
    sum=$(($1 + $2))
    echo "Sum: $sum"
}

# Calling functions
greet "Sudiksha"
add 10 20
```

### Output

```text
Hello, Sudiksha!
Sum: 30
```

### Explanation

- `greet()` accepts a name as an argument and prints a greeting.
- `$1` represents the first argument passed to the function.
- `add()` accepts two numbers and calculates their sum.
- Functions help reuse code and keep scripts organized.

---

## Task 2: Functions for Disk and Memory Usage

**File:** `disk_check.sh`

### Code

```bash
#!/bin/bash

# Function to check disk usage
check_disk() {
    echo "Disk Usage:"
    df -h /
}

# Function to check memory usage
check_memory() {
    echo "Memory Usage:"
    free -h
}

# Main section
echo "===== System Resource Check ====="

check_disk

echo ""

check_memory
```

### Output

```text
===== System Resource Check =====
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/vda1        19G  5.5G   13G  30% /

Memory Usage:
               total        used        free      shared  buff/cache   available
Mem:           1.9Gi       447Mi       1.0Gi       1.1Mi       549Mi       1.4Gi
Swap:          1.0Gi          0B       1.0Gi
```

### Explanation

- `df -h /` displays disk usage of the root filesystem in human-readable format.
- `free -h` displays memory usage.
- Separate functions make system resource checks reusable.

---

## Task 3: Strict Mode – set -euo pipefail

**File:** `strict_demo.sh`

### Code

```bash
#!/bin/bash

set -euo pipefail

echo "Testing pipefail"

ls /nonexistent_folder | wc -l

echo "This line will not execute."
```

### Output

```text
Testing pipefail
ls: cannot access '/nonexistent_folder': No such file or directory
0
```

The script stopped before printing the final line because the pipeline failed.

### Understanding the Three Flags

**1. set -e**

Stops the script when an unhandled command returns a non-zero exit status.

**2. set -u**

Treats the use of an unset variable as an error.

**3. set -o pipefail**

Makes a pipeline return a failure status if a command within that pipeline fails.

### Practical Observations

- With `set -u`, an undefined variable produced an `unbound variable` error.
- With `set -e`, a failed command stopped the script before the next command.
- With `set -o pipefail` combined with `set -e`, a failed pipeline stopped the script.

These options help make shell scripts safer and easier to debug.

---

## Task 4: Local and Global Variables

**File:** `local_demo.sh`

### Code

```bash
#!/bin/bash

# Function using local variable
local_example() {
    local NAME="Sudiksha"
    echo "Inside local function: $NAME"
}

# Function using regular variable
global_example() {
    NAME="DevOps Engineer"
    echo "Inside global function: $NAME"
}

echo "===== Local Variable Demo ====="

local_example

echo "Outside local function: ${NAME:-Not Defined}"

echo ""

echo "===== Global Variable Demo ====="

global_example

echo "Outside global function: $NAME"
```

### Output

```text
===== Local Variable Demo =====
Inside local function: Sudiksha
Outside local function: Not Defined

===== Global Variable Demo =====
Inside global function: DevOps Engineer
Outside global function: DevOps Engineer
```

### Explanation

- The `local` keyword restricts a variable to the function in which it is declared.
- A regular variable assigned inside a function is available outside that function in the current shell.
- Local variables help avoid unintended changes to other variables.

---

## Task 5: System Information Reporter

**File:** `system_info.sh`

### Code

```bash
#!/bin/bash

set -euo pipefail

# Function to display hostname and OS information
show_system_info() {
    echo "Hostname: $(hostname)"
    echo "OS Information:"
    cat /etc/os-release | grep PRETTY_NAME
}

# Function to display system uptime
show_uptime() {
    echo "System Uptime:"
    uptime -p
}

# Function to display top 5 disk usage entries
show_disk_usage() {
    echo "Top 5 Disk Usage:"
    df -h | head -n 6
}

# Function to display memory usage
show_memory_usage() {
    echo "Memory Usage:"
    free -h
}

# Function to display top 5 CPU-consuming processes
show_top_processes() {
    echo "Top 5 CPU-Consuming Processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
}

# Main function
main() {
    echo "================================"
    echo "       SYSTEM INFO REPORT"
    echo "================================"

    echo ""
    show_system_info

    echo ""
    echo "--------------------------------"
    show_uptime

    echo ""
    echo "--------------------------------"
    show_disk_usage

    echo ""
    echo "--------------------------------"
    show_memory_usage

    echo ""
    echo "--------------------------------"
    show_top_processes

    echo ""
    echo "================================"
    echo "       REPORT COMPLETED"
    echo "================================"
}

# Execute main function
main
```

### Output

```text
================================
       SYSTEM INFO REPORT
================================

Hostname: ubuntu
OS Information:
PRETTY_NAME="Ubuntu 24.04.5 LTS"

--------------------------------
System Uptime:
up 34 minutes

--------------------------------
Top 5 Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           191M  996K  190M   1% /run
/dev/vda1        19G  5.5G   13G  30% /
tmpfs           952M   84K  952M   1% /dev/shm
tmpfs           5.0M     0  5.0M   0% /run/lock
/dev/vda16      881M  117M  703M  15% /boot

--------------------------------
Memory Usage:
               total        used        free      shared  buff/cache   available
Mem:           1.9Gi       447Mi       1.0Gi       1.1Mi       549Mi       1.4Gi
Swap:          1.0Gi          0B       1.0Gi

--------------------------------
Top 5 CPU-Consuming Processes:
    PID COMMAND         %CPU
   1234 sshd             0.2
   1308 node             0.1
   1329 runtime-info-se  0.1
   1274 node             0.1
      1 systemd           0.0

================================
       REPORT COMPLETED
================================
```

*Note: System resource values, uptime, process IDs and CPU usage can change between executions.*

### Explanation

- `hostname` displays the system hostname.
- `/etc/os-release` provides operating system information.
- `uptime -p` displays system uptime.
- `df -h` displays disk usage.
- `free -h` displays memory usage.
- `ps` lists processes sorted by CPU usage.
- `main()` organizes and executes all reporting functions.
- `set -euo pipefail` enables strict mode.

---

## What I Learned Today

1. How to create and call reusable functions in Bash scripts.
2. How strict mode (`set -euo pipefail`) helps detect errors and improve script reliability.
3. How to use local and global variables and combine multiple functions to build a system information reporter.

---

## Conclusion

Day 18 helped me improve my shell scripting skills by practicing functions, strict mode, variable scope, and system monitoring commands.

**#90DaysOfDevOps #DevOpsKaJosh #TrainWithShubham**
