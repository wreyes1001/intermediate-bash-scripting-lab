#!/bin/bash
# sysinfo.sh - System Information Tool with menu, arguments, and formatting

# Function to display help
show_help() {
    echo "SysInfo Tool - A simple system information utility"
    echo
    echo "Usage: $0 [OPTION]"
    echo
    echo "Options:"
    echo "  -h, --help    Show this help message and exit"
    echo
    echo "When run without arguments, a menu will be displayed for selecting options."
}

# Check for command-line arguments
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

while true; do
    clear
    echo "=================================="
    echo "   Welcome to the SysInfo Tool   "
    echo "=================================="
    echo "Generated: $(date)"
    echo "----------------------------------"
    echo "Select one of the following options:"
    echo "1: Show System Info"
    echo "2: Show Disk Usage"
    echo "3: Show Current Users"
    echo "4: Show Top Processes"
    echo "5: Exit"
    echo "----------------------------------"
    read -p "Enter your choice [1-5]: " choice

    if [ "$choice" -eq 1 ]; then
        echo "=================================="
        echo "        System Information        "
        echo "Generated: $(date)"
        echo "=================================="
        if [ -f /etc/os-release ]; then
            grep -E '^PRETTY_NAME' /etc/os-release | cut -d= -f2 | tr -d '"'
        else
            lsb_release -a
        fi
        echo "Hostname: $(hostname)"
        echo "Kernel: $(uname -r)"
        echo "Uptime: $(uptime -p)"
        echo "----------------------------------"
        read -p "Press Enter to return to the menu..."

    elif [ "$choice" -eq 2 ]; then
        echo "=================================="
        echo "           Disk Usage             "
        echo "Generated: $(date)"
        echo "=================================="
        df -h | awk 'NR==1 || /^\/dev/'
        echo "----------------------------------"
        read -p "Press Enter to return to the menu..."

    elif [ "$choice" -eq 3 ]; then
        echo "=================================="
        echo "       Current Users & Apps       "
        echo "Generated: $(date)"
        echo "=================================="
        w
        echo "----------------------------------"
        read -p "Press Enter to return to the menu..."

    elif [ "$choice" -eq 4 ]; then
        echo "=================================="
        echo "         Top 5 Processes          "
        echo "Generated: $(date)"
        echo "=================================="
        # Show top 5 CPU processes (skip header line 1)
        ps -eo pid,user,pcpu,comm --sort=-pcpu | head -n 6 | awk '
            BEGIN {
                printf "+------+-------+--------+-------------+\n"
                printf "| PID  | User  | CPU%%   | Command     |\n"
                printf "+------+-------+--------+-------------+\n"
            }
            NR>1 {
                printf "| %-4s | %-5s | %-6s | %-11s |\n", $1, $2, $3"%", $4
            }
            END {
                printf "+------+-------+--------+-------------+\n"
            }'
        echo "----------------------------------"
        read -p "Press Enter to return to the menu..."

    elif [ "$choice" -eq 5 ]; then
        echo "Exiting... Goodbye!"
        exit 0

    else
        echo "Invalid option, please try again."
        read -p "Press Enter to continue..."
    fi
done
