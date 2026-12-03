#!/bin/bash
# Author: Garima

echo "================================"
echo "System Information Report"
echo "Name: Garima"
echo "Roll Number: 2601010311"
echo "Date: $(date)"
echo "================================"

echo ""
echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo ""
echo "Number of CPU Cores:"
nproc

echo ""
echo "Memory Information:"
free -h | awk 'NR==2 {print "Total Memory: "$2"\nUsed Memory: "$3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
