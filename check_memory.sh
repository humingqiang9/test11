#!/bin/bash

# Script to check system memory usage and save the report to a file

# Generate a random filename for the report
REPORT_FILE="/workspace/memory_report_$(openssl rand -hex 8).txt"

# Get memory usage information using the 'free' command and save it
free -h > "$REPORT_FILE"

# Append additional memory information from /proc/meminfo
echo -e "\nDetailed /proc/meminfo:" >> "$REPORT_FILE"
cat /proc/meminfo >> "$REPORT_FILE"

echo "Memory usage report saved to: $REPORT_FILE"