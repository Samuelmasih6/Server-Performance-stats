#!/bin/bash

print_header() {
    echo "==================================="
    echo "SERVER PERFORMANCE STATS"
    echo "==================================="
}

system_info() {
    echo
    echo "System Information"
    echo "------------------"

    echo "Date      : $(date)"
    echo "Hostname  : $(hostname)"
}

cpu_usage() {
    cpu=$(top -bn1 | grep "%Cpu" | awk '{print 100 - $8}')
    echo
    echo "CPU Usage"
    echo "---------"
    printf "Total CPU Usage : %.2f%%\n" "$cpu"
}

memory_usage() {
    read total used free shared buff available <<< $(free -m | awk '/Mem:/ {print $2,$3,$4,$5,$6,$7}')

    percent=$(awk "BEGIN {printf \"%.2f\", ($used/$total)*100}")

    echo
    echo "Memory Usage"
    echo "------------"
    echo "Total Memory     : ${total} MB"
    echo "Used Memory      : ${used} MB"
    echo "Available Memory : ${available} MB"
    echo "Usage Percentage : ${percent}%"
}

disk_usage() {
    read total used available percent <<< $(df -h / | awk 'NR==2 {print $2,$3,$4,$5}')

    echo
    echo "Disk Usage"
    echo "----------"
    echo "Total Disk Space : $total"
    echo "Used Space       : $used"
    echo "Available Space  : $available"
    echo "Usage Percentage : $percent"
}

top_cpu_processes() {
    echo
    echo "Top 5 Processes by CPU Usage"
    echo "----------------------------"

    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
}

top_memory_processes() {
    echo
    echo "Top 5 Processes by Memory Usage"
    echo "-------------------------------"

    ps -eo pid,comm,%mem --sort=-%mem | head -n 6
}

os_version() {
    os=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

    echo
    echo "Operating System"
    echo "----------------"
    echo "OS : $os"
}

uptime_info() {
    echo
    echo "System Uptime"
    echo "-------------"
    echo "Uptime : $(uptime -p)"
}

load_average() {
    echo
    echo "Load Average"
    echo "------------"
    echo "1, 5, 15 min :$(uptime | awk -F'load average:' '{print $2}')"
}

logged_users() {
    echo
    echo "Logged-in Users"
    echo "---------------"
    echo "Current Users : $(who | wc -l)"
}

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
