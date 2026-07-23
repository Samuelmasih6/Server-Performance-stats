#!/bin/bash

print_header(){
	echo "^_^ Server Performance stats ^_^"
	echo
}

system_info(){
	echo "Server Information"
	echo 
	current_date=$(date)
	host=$(hostname)

	echo "Date: $current_date"
	echo "Hostname: $host"
}

print_header
system_info
