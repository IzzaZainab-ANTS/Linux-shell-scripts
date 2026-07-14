#!/bin/bash

echo "Enter the log file name:"
read logfile

if [ ! -f "$logfile" ]; then
    echo "Error: File does not exist."
    exit 1
fi
echo "Existing Errors and Warnings"
grep -in "error\|warning" "$logfile"


tail -n 0 -F "$logfile" | while read line
do

    if echo "$line" | grep -qi "error\|warning"; then
        echo
        echo "New Detection!!" 
        echo "$line"
        echo " " 
    fi
done
