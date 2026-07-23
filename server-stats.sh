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

print_header
system_info
cpu_usage
memory_usage
