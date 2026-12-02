#!/bin/bash
# Author: Animay Roy (Roll No: 2601730288)
# Description: Prints a system information report.

echo "=================================================="
echo " System Information Report"
echo " Student: Animay Roy | Roll No: 2601730288"
echo " Date   : $(date)"
echo "=================================================="
echo "CPU Model     : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2}')"
echo "Physical Cores: $(lscpu | awk -F: '/^Core\(s\) per socket/ {c=$2} /^Socket\(s\)/ {s=$2} END {print c*s}')"
echo "Logical CPUs  : $(nproc)"
echo "Memory        : $(free -h | awk '/^Mem:/ {print "Total: "$2" | Used: "$3}')"
echo
echo "Top 3 Processes by CPU Usage:"
ps aux --sort=-%cpu | sed -n '2,4p'
echo "=================================================="
echo "Report generated successfully."
