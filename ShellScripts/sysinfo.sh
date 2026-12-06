#!/bin/bash
# Author: Vardaan (Roll No: 2601060034)
# Description: Displays system summary including CPU, memory, and top CPU processes.

CPU_MODEL=$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
if [ -z "$CPU_MODEL" ]; then
    CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
fi

CPU_CORES=$(nproc 2>/dev/null || lscpu | awk '/^CPU\(s\):/ {print $2; exit}')
MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')
TOP_PROCS=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4)

echo "============================================================"
echo "  System Information Report"
echo "  Name: Vardaan | Roll No: 2601060034"
echo "  Date: $(date)"
echo "============================================================"
echo "CPU Model : $CPU_MODEL"
echo "CPU Cores : $CPU_CORES"
echo "Memory    : $MEM_INFO"
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "$TOP_PROCS"
echo "============================================================"
echo "Report generated successfully."
