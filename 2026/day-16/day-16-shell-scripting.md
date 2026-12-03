# Day 16 – Shell Scripting Basics

## Overview

Today I learned the fundamentals of Bash shell scripting, including shebang, variables, user input, conditional statements, and service status checking.

## Task 1: First Shell Script

**File: `hello.sh`**

```bash
#!/bin/bash

echo "Hello, DevOps!"
```

**Execution:**

```bash
chmod +x hello.sh
./hello.sh
```

**Output:**

```text
Hello, DevOps!
```

**What happens if we remove the shebang?**

The script may still execute when launched from Bash because Bash can use a fallback mechanism. However, the shebang specifies the interpreter and is recommended.

## Task 2: Variables

**File: `variables.sh`**

```bash
#!/bin/bash

NAME="Sudiksha"
ROLE="DevOps Engineer"

echo "Hello, I am $NAME and I am a $ROLE"
```

**Execution:**

```bash
bash variables.sh
```

**Output:**

```text
Hello, I am Sudiksha and I am a DevOps Engineer
```

**Single Quotes vs Double Quotes**

- Single quotes (`' '`) treat variables as literal text.
- Double quotes (`" "`) expand variables and display their values.

**Example:**

```bash
echo 'Hello, $NAME'
echo "Hello, $NAME"
```

**Output:**

```text
Hello, $NAME
Hello, Sudiksha
```

## Task 3: User Input with read

**File: `greet.sh`**

```bash
#!/bin/bash

read -p "Enter your name: " NAME
read -p "Enter your favourite tool: " TOOL

echo "Hello $NAME, your favourite tool is $TOOL"
```

**Execution:**

```bash
bash greet.sh
```

**Output:**

```text
Enter your name: Sudiksha
Enter your favourite tool: Docker
Hello Sudiksha, your favourite tool is Docker
```

## Task 4: If-Else Conditions

### 4.1 Number Checking

**File: `check_number.sh`**

```bash
#!/bin/bash

read -p "Enter a number: " NUM

if [ "$NUM" -gt 0 ]; then
    echo "Positive number"
elif [ "$NUM" -lt 0 ]; then
    echo "Negative number"
else
    echo "Zero"
fi
```

**Execution:**

```bash
bash check_number.sh
```

**Test Outputs:**

| Input | Output |
|---|---|
| 10 | Positive number |
| -5 | Negative number |
| 0 | Zero |

### 4.2 File Existence Check

**File: `file_check.sh`**

```bash
#!/bin/bash

read -p "Enter filename: " FILE

if [ -f "$FILE" ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
```

**Execution:**

```bash
bash file_check.sh
```

**Test Outputs:**

```text
Enter filename: hello.sh
File exists
```

```text
Enter filename: test.txt
File does not exist
```

## Task 5: Server Status Check

**File: `server_check.sh`**

```bash
#!/bin/bash

SERVICE="nginx"

read -p "Do you want to check the status? (y/n): " CHOICE

if [ "$CHOICE" = "y" ]; then
    if systemctl status "$SERVICE" --no-pager; then
        echo "$SERVICE is active"
    else
        echo "$SERVICE is not active"
    fi
elif [ "$CHOICE" = "n" ]; then
    echo "Skipped."
else
    echo "Invalid choice"
fi
```

**Execution:**

```bash
bash server_check.sh
```

**Test Outputs:**

When the user selects `y`, the script displays the service status using `systemctl status` and prints whether the service is active or not.

When the user selects `n`:

```text
Do you want to check the status? (y/n): n
Skipped.
```

Note: The nginx service was not active in my testing environment.

## What I Learned

1. Understood the shebang and how Bash scripts are executed.
2. Learned variables, echo, read, and the difference between single and double quotes.
3. Practiced if-else conditions, file existence checks, and service status checking using systemctl.

## Conclusion

Successfully completed Day 16 of the #90DaysOfDevOps challenge and practiced six Bash shell scripts.

**Tags:** #90DaysOfDevOps #DevOpsKaJosh #TrainWithShubham