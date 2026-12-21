#!/bin/bash

set -euo pipefail

#--------------------------------------------------------------------------------------------#

#Thresholds
cpu_limit=80
mem_limit=80
disk_limit=80
process_limit=80

#--------------------------------------------------------------------------------------------#

#CPU USAGE
cpu_util=$(top -bn1 | grep -i "%Cpu(s)" | awk '{print $2}' | cut -d'.' -f1)

if [ "$cpu_util" -gt "$cpu_limit" ]; then
	echo "ALERT: High CPU Usage: $CPU%"
else
	echo "CPU Usage: $cpu_util%"
fi

#--------------------------------------------------------------------------------------------#

#MEMORY USAGE
mem_util=$(free -h | grep Mem | awk '{print int($3/$2*100)}')

if [ "$mem_util" -gt "$mem_limit" ]; then
    echo "ALERT: High Memory Usage: $mem_util%"
else
    echo "Memory Usage: $mem_util%"
fi

#--------------------------------------------------------------------------------------------#

#DISK USAGE
disk_util=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$disk_util" -gt "$disk_limit" ]; then
    echo "ALERT: High Disk Usage: $disk_util%"
else
    echo "Disk Usage: $disk_util%"
fi

#--------------------------------------------------------------------------------------------#

#RUNNING PROCESS
process_util=$(ps -e --no-headers | wc -l)

if [ "$process_util" -gt "$process_limit" ]; then
    echo "ALERT: Too Many Processes: $process_util"
else
    echo "Running Processes: $process_util"
fi
