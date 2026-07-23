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

print_header
system_info

cpu_usage() {
    cpu=$(top -bn1 | grep "%Cpu" | awk '{print 100 - $8}')
    echo
    echo "CPU Usage"
    echo "---------"
    printf "Total CPU Usage : %.2f%%\n" "$cpu"
}

cpu_usage
