#!/bin/bash

# Script to check system memory usage and save the report to a file with a random name

# Get the memory usage report using the 'free' command
memory_report=$(free -h)

# Generate a random filename for the output, ensuring it has a .sh extension
# This uses /dev/urandom for randomness and tr to filter printable characters
random_filename=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1).sh

# Print the memory report to the console (optional, for immediate viewing)
echo "Current Memory Usage:"
echo "$memory_report"
echo "Saving report to: $random_filename"

# Save the memory report to the randomly named file
echo "$memory_report" > "$random_filename"

echo "Memory report saved successfully!"