# Day 17 – Shell Scripting: Loops, Arguments & Error Handling

## Objective
Learn shell scripting concepts including loops, command-line arguments, package installation, and error handling.

## Task 1: For Loop

Created `for_loop.sh` to iterate through an array of fruits.

```bash
#!/bin/bash

fruits=("Apple" "Banana" "Mango" "Orange" "Grapes")

for fruit in "${fruits[@]}"
do
    echo "$fruit"
done
```

**Output:**
```text
Apple
Banana
Mango
Orange
Grapes
```

## Task 2: Count Using For Loop

Created `count.sh` to print numbers from 1 to 10.

```bash
#!/bin/bash

for i in {1..10}
do
    echo "$i"
done
```

**Output:**
```text
1
2
3
4
5
6
7
8
9
10
```

## Task 3: Countdown Using While Loop

Created `countdown.sh` to print numbers in reverse order.

```bash
#!/bin/bash

read -p "Enter a number: " num

while [ "$num" -ge 0 ]
do
    echo "$num"
    num=$((num - 1))
done

echo "Done!"
```

**Output:**
```text
Enter a number: 5
5
4
3
2
1
0
Done!
```

## Task 4: Command-Line Arguments

Created `greet.sh` to accept a name as an argument.

```bash
#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./greet.sh <name>"
    exit 1
fi

echo "Hello, $1!"
```

**Output:**
```text
./greet.sh
Usage: ./greet.sh <name>

./greet.sh Sudiksha
Hello, Sudiksha!
```

Created `args_demo.sh` to display command-line arguments.

```bash
#!/bin/bash

echo "Total arguments: $#"
echo "All arguments: $@"
echo "Script name: $0"
```

**Output:**
```text
./args_demo.sh Sudiksha DevOps Linux

Total arguments: 3
All arguments: Sudiksha DevOps Linux
Script name: ./args_demo.sh
```

## Task 5: Package Installation

Created `install_packages.sh` to check and install packages using APT.

```bash
#!/bin/bash

# Check root permission
if [ "$EUID" -ne 0 ]; then
    echo "Run as root"
    exit 1
fi

# Package list
packages=("nginx" "curl" "wget")

# Check and install packages
for package in "${packages[@]}"
do
    if dpkg -s "$package" &> /dev/null; then
        echo "$package is already installed"
    else
        echo "Installing $package..."

        if apt-get install -y "$package"; then
            echo "$package installed successfully"
        else
            echo "Failed to install $package"
        fi
    fi
done

echo "Package installation process completed!"
```

**Output (Final Successful Run):**
```text
Installing nginx...
nginx installed successfully
curl is already installed
wget is already installed
Package installation process completed!
```

**Note:** Initially, nginx installation failed due to outdated package indexes (404 error). After running `apt-get update`, the installation completed successfully.

## Task 6: Error Handling

Created `safe_script.sh` using `set -e` and `||` to handle errors.

```bash
#!/bin/bash

set -e

mkdir -p /tmp/devops-test || { echo "Failed to create directory"; exit 1; }

cd /tmp/devops-test || { echo "Failed to enter directory"; exit 1; }

touch test.txt || { echo "Failed to create file"; exit 1; }

echo "Directory and file created successfully"
```

**Output:**
```text
Directory and file created successfully
```

**File Verification:**
```text
-rw------- 1 root root 0 Dec 5 14:32 test.txt
```

## Key Learnings

1. Learned how to use `for` and `while` loops in Bash scripting.
2. Understood command-line arguments such as `$1`, `$#`, `$@`, and `$0`.
3. Learned package installation, root permission checks, and error handling using `set -e` and `||`.

## Conclusion

Successfully completed Day 17 shell scripting tasks and practiced loops, arguments, package management, and error handling in Ubuntu.