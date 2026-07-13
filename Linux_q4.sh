#!/bin/bash

echo "Enter the log file name:"
read logfile

if [ ! -f "$logfile" ]; then
    echo "Error: File does not exist."
    exit 1
fi
echo "Existing Errors and Warnings"
grep -in "error\|warning" "$logfile"

echo
echo "Monitoring for new Errors and Warnings..."
echo "Press Ctrl+C to stop."

line_no=$(wc -l < "$logfile")

tail -n 0 -F "$logfile" | while read line
do
    ((line_no++))

    if echo "$line" | grep -qi "error\|warning"; then
        echo
        echo "New Detection!!" 
        echo "Line $line_no: $line"
        echo " " 
    fi
done