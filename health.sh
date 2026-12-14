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
