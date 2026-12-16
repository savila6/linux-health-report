#!/bin/bash
memory_limit=100000
disk_limit=0

echo "Health Report"
echo 
echo "Hostname:"
hostname
echo
echo "Date:"
date
echo
echo "Uptime:"
uptime -p
echo
echo "Memory:"
free -h
echo
echo "DiskSpace:"
df  -h /
echo
echo "Running processes"
echo
echo "CPU:"
ps aux --sort=-%cpu | head -n 6
echo
echo "Memory:"
ps aux --sort=-%mem | head -n 6
echo
echo "Users logged:"
who
echo
echo "Memory Check:"
memory=$( free --mega | awk 'NR == 2 {print $4}')
echo $memory"Mb"
echo
echo "Disk Check:"
disk=$( df -m / |  awk 'NR == 2{print $5}'| tr -d '%')
echo $disk"%"
echo

if [ "$memory" -lt "$memory_limit" ]; then
	 echo "*ALERT* - Memory is under the limit ("$memory"Mb)"
fi
if [ "$disk" -gt "$disk_limit" ]; then
	echo "*ALERT* - Disk usage is over the limit ("$disk"%)"
fi
