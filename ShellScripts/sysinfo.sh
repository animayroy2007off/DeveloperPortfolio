#!/bin/bash
# ==============================================================================
# Script Name: sysinfo.sh
# Description: Automated System Information Report Generator
# Author: Animay Roy
# Roll Number: 2026CSF042
# Program: B.Tech Computer Science & Engineering (1st Year, Semester 1)
# Course: Computer Systems Fundamentals (CO2 - Capstone)
# ==============================================================================

# Header line with student name, roll number, and current date
CURRENT_DATE=$(date "+%A, %d %B %Y %T %Z")
echo "=============================================================================="
echo " SYSTEM INFORMATION REPORT"
echo " Author     : Animay Roy"
echo " Roll Number: 2026CSF042"
echo " Generated  : $CURRENT_DATE"
echo "=============================================================================="
echo ""

# CPU Model and number of cores
echo "--- [1] CPU SPECIFICATIONS ---"
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL=$(lscpu | grep -E "Model name:" | sed -e 's/Model name:[[:space:]]*//')
    CPU_CORES=$(lscpu | grep -E "^CPU\(s\):" | awk '{print $2}')
else
    CPU_MODEL=$(grep -m 1 "model name" /proc/cpuinfo | awk -F: '{print $2}' | sed 's/^[ \t]*//')
    CPU_CORES=$(grep -c "^processor" /proc/cpuinfo)
fi
echo "CPU Model       : ${CPU_MODEL:-Unknown CPU}"
echo "Total CPU Cores : ${CPU_CORES:-1}"
echo ""

# Total and Used Memory using free -h and awk
echo "--- [2] MEMORY UTILIZATION ---"
TOTAL_MEM=$(free -h | awk '/^Mem:/ {print $2}')
USED_MEM=$(free -h | awk '/^Mem:/ {print $3}')
FREE_MEM=$(free -h | awk '/^Mem:/ {print $4}')
AVAIL_MEM=$(free -h | awk '/^Mem:/ {print $7}')
echo "Total Memory     : $TOTAL_MEM"
echo "Used Memory      : $USED_MEM"
echo "Free Memory      : $FREE_MEM"
echo "Available Memory : $AVAIL_MEM"
echo ""

# Top 3 processes by CPU usage
echo "--- [3] TOP 3 PROCESSES BY CPU USAGE ---"
echo "USER         PID  %CPU  %MEM  COMMAND"
ps aux --no-headers | sort -k3 -r -n | head -n 3 | awk '{printf "%-10s %6s %5s %5s  %s\n", $1, $2, $3, $4, $11}'
echo ""

# Footer line
echo "=============================================================================="
echo "Report generated successfully."
echo "=============================================================================="
