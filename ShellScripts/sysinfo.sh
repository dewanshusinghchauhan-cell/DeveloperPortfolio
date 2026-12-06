#!/bin/bash
# Author: Deepak Singh Chauhan
# Roll Number: 2601010055
# Purpose: Generate a system information report

echo "========================================"
echo "SYSTEM INFORMATION REPORT"
echo "========================================"
echo "Name: Deepak Singh Chauhan"
echo "Roll Number: 2601010055"
echo "Date: $(date)"
echo "----------------------------------------"

echo "CPU Information:"
lscpu | grep -E 'Model name|^CPU\(s\):' | head -2

echo "----------------------------------------"
echo "Memory Information:"
free -h | awk '/Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo "----------------------------------------"
echo "Top 3 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -4

echo "----------------------------------------"
echo "Report generated successfully."
