#!/bin/bash

disk_threshold=75
memory_threshold=80
cpu_threshold=85
log_file="alert.log"

log_alert(){
	message=$1
	timestamp=$(date "+%Y-%m-%d %H:%M:%S")
	echo "[ALERT] $message"
	echo "[$timestamp] [Alert] $message" >> "$log_file"
}

echo "=======================DISK USAGE================================="
echo 
diskusage_value=$(df -h / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Current Disk Usage Percentage : "${diskusage_value}"%"

if [ $diskusage_value -gt $disk_threshold ]; then
	log_alert "High Disk Usage : ${diskusage_value}%"
fi
echo 
echo "======================MEMORY USAGE================================="
echo 
used_memory=$(free | awk 'NR==2 {print $3}')

total_memory=$(free | awk 'NR==2 {print $2}')

memory=$((used_memory*100/total_memory))

echo "Current Memory Percentage : "${memory}"%"

if [ $memory -gt $memory_threshold ]; then
	log_alert "High Memory Usage : ${memory}%"
fi
echo 
echo "=========================CPU USAGE=================================="
echo 
cpu_table=$(ps aux --sort=-%cpu | head -n 11)
cpu_percentage=$(ps aux --sort=-%cpu | awk 'NR==2 {print $3}' | awk '{print int($1)}')
echo "Top running Processes"
echo "$cpu_table"

if [ $cpu_percentage -gt $cpu_threshold ]; then
        log_alert "High CPU Usage : ${cpu_percentage}%"
fi
