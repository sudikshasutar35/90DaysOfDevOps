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
