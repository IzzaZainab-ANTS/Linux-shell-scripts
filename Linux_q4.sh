#!/bin/bash

echo "Enter the log file name:"
read logfile

if [ ! -f "$logfile" ]; then
    echo "Error: File does not exist."
    exit 1
fi
echo "Existing Errors and Warnings"
grep -in "error\|warning" "$logfile"



lastline=$(wc -l < "$logfile")
lineno=$lastline

echo "Monitoring '$logfile' for new errors/warnings... (Ctrl+C to stop)"

while true
do
    current=$(wc -l < "$logfile")
    difference=$((current - lastline))

    if [ "$difference" -gt 0 ]; then
        while read -r line
        do
            lineno=$((lineno + 1))
            if echo "$line" | grep -qi "error\|warning"; then
                echo "[ALERT] Line $lineno: $line"
            fi
        done < <(tail -n "$difference" "$logfile")
    fi

    lastline=$current
    sleep 1
done
