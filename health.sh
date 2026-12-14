#!/bin/bash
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
