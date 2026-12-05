#!/bin/bash
# Author: Dalima Sharma (Roll No: 2601630004)
# Purpose: Print a formatted system information report

echo "=============================================="
echo " System Report | Dalima Sharma | 2601630004"
echo " Date: $(date)"
echo "=============================================="

echo
echo "--- CPU ---"
model=$(lscpu | awk -F: "/Model name/ {gsub(/^ +/,\"\",\$2); print \$2}")
cores=$(lscpu | awk -F: "/^CPU\(s\)/ {gsub(/^ +/,\"\",\$2); print \$2}")
echo "Model : $model"
echo "Cores : $cores"

echo
echo "--- Memory ---"
free -h | awk "/^Mem:/ {print \"Total : \" \$2 \"\nUsed  : \" \$3}"

echo
echo "--- Top 3 processes by CPU ---"
ps aux --sort=-%cpu | head -4 | awk "{printf \"%-12s %-8s %-6s %s\n\", \$1, \$2, \$3, \$11}"

echo
echo "Report generated successfully."
