#!/bin/bash

GREEN="\e[32m"
BLUE="\e[34m"
CYAN="\e[36m"
BOLD="\e[1m"
RESET="\e[0m"

check_dependencies() {

    local commands=("top" "free" "df" "ps" "awk" "grep" "hostname" "uptime" "who")

    for cmd in "${commands[@]}"; do
        if ! command -v "$cmd" &>/dev/null; then
            echo "Error: '$cmd' is not installed."
            exit 1
        fi
    done
}

print_header() {

    clear

    echo -e "${BOLD}${CYAN}"
    echo "==========================================================="
    echo "               SERVER PERFORMANCE STATS"
    echo "==========================================================="
    echo -e "${RESET}"
}

print_section() {

    echo
    echo -e "${BOLD}${BLUE}$1${RESET}"
    printf '%.0s-' {1..55}
    echo
}

system_info() {

    local timestamp
    timestamp=$(date "+%d-%m-%Y %I:%M:%S %p")

    print_section "System Information"

    printf "%-20s %s\n" "Generated At:" "$timestamp"
    printf "%-20s %s\n" "Hostname:" "$(hostname)"
}

os_version() {

    local os

    os=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

    print_section "Operating System"

    printf "%-20s %s\n" "OS:" "$os"
}

uptime_info() {

    print_section "System Uptime"

    printf "%-20s %s\n" "Uptime:" "$(uptime -p)"
}

load_average() {

    local load

    load=$(uptime | awk -F'load average:' '{print $2}')

    print_section "Load Average"

    printf "%-20s %s\n" "1, 5, 15 min:" "$load"
}

logged_users() {

    local users

    users=$(who | wc -l)

    print_section "Logged-in Users"

    printf "%-20s %s\n" "Current Users:" "$users"

    if [ "$users" -gt 0 ]; then
        echo
        who
    fi
}

cpu_usage() {

    local cpu

    cpu=$(top -bn1 | awk '/%Cpu/ {print 100 - $8}')

    print_section "CPU Usage"

    printf "%-20s %.2f%%\n" "Total CPU Usage:" "$cpu"
}

memory_usage() {

    local total used free shared cache available percent

    read total used free shared cache available <<< \
        $(free -m | awk '/Mem:/ {print $2,$3,$4,$5,$6,$7}')

    percent=$(awk "BEGIN {printf \"%.2f\", ($used/$total)*100}")

    print_section "Memory Usage"

    printf "%-20s %s MB\n" "Total Memory:" "$total"
    printf "%-20s %s MB\n" "Used Memory:" "$used"
    printf "%-20s %s MB\n" "Available Memory:" "$available"
    printf "%-20s %s%%\n" "Usage Percentage:" "$percent"
}

disk_usage() {

    local total used available percent

    read total used available percent <<< \
        $(df -h / | awk 'NR==2 {print $2,$3,$4,$5}')

    print_section "Disk Usage"

    printf "%-20s %s\n" "Total Disk:" "$total"
    printf "%-20s %s\n" "Used Space:" "$used"
    printf "%-20s %s\n" "Available Space:" "$available"
    printf "%-20s %s\n" "Usage Percentage:" "$percent"
}

top_cpu_processes() {

    print_section "Top 5 Processes by CPU Usage"

    printf "%-8s %-25s %s\n" "PID" "COMMAND" "%CPU"
    echo "-------------------------------------------------------"

    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 | tail -n 5
}

top_memory_processes() {

    print_section "Top 5 Processes by Memory Usage"

    printf "%-8s %-25s %s\n" "PID" "COMMAND" "%MEM"
    echo "-------------------------------------------------------"

    ps -eo pid,comm,%mem --sort=-%mem | head -n 6 | tail -n 5
}

main() {

    check_dependencies

    print_header

    system_info
    os_version
    uptime_info
    load_average
    logged_users

    cpu_usage
    memory_usage
    disk_usage

    top_cpu_processes
    top_memory_processes

    echo
    echo "==========================================================="
    echo -e "${GREEN}Report generated successfully.${RESET}"
    echo "==========================================================="
}

main
