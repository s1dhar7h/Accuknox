#!/bin/bash

set -euo pipefail

#--------------------------------------------------------------------------------------------#

#Thresholds
cpu_limit=80
mem_limit=80
disk_limit=80
process_limit=250

LOG_FILE="/home/ec2-user/Accuknox/Problem_Statement_2/monitoring_script.log"

#--------------------------------------------------------------------------------------------#

log_msg() {
	local msg="$1"
	local timestamp
	timestamp=$(date '+%Y-%m-%d %H:%M:%S')

	echo -e "$msg"
	echo -e "[$timestamp] $msg" | sed -r 's/\x1B\[[0-9;]*[mK]//g' >> "$LOG_FILE"
}

#--------------------------------------------------------------------------------------------#

#CPU USAGE
cpu_util=$(top -bn1 | grep -i "%Cpu(s)" | awk '{print $2}' | cut -d'.' -f1)

if [ "$cpu_util" -gt "$cpu_limit" ]; then
	log_msg "\e[1;31mALERT\e[0m: High CPU Usage: \e[31m${cpu_util}%\e[0m"
else
	log_msg "\e[32mCPU Usage: $cpu_util%\e[0m"
fi

#--------------------------------------------------------------------------------------------#

#MEMORY USAGE
mem_util=$(free -h | grep Mem | awk '{print int($3/$2*100)}')

if [ "$mem_util" -gt "$mem_limit" ]; then
    log_msg "\e[1;31mALERT\e[0m: High Memory Usage: \e[31m${mem_util}\e[0m%"
else
    log_msg "\e[32mMemory Usage: $mem_util%\e[0m"
fi

#--------------------------------------------------------------------------------------------#

#DISK USAGE
disk_util=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$disk_util" -gt "$disk_limit" ]; then
    log_msg "\e[1;31mALERT\e[0m: High Disk Usage: \e[31m${disk_util}%\e[0m"
else
    log_msg "\e[32mDisk Usage: $disk_util%\e[0m"
fi

#--------------------------------------------------------------------------------------------#

#RUNNING PROCESS
process_util=$(ps -e --no-headers | wc -l)

if [ "$process_util" -gt "$process_limit" ]; then
    log_msg "\e[1;31mALERT\e[0m: Too Many Processes: \e[31m${process_util}\e[0m"
else
    log_msg "\e[32mRunning Processes: $process_util\e[0m"
fi
