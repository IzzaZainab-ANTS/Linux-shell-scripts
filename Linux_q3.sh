#!/bin/bash

report="system_report.txt"

echo "--> System Report " > "$report"
echo "Date: $(date)" >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> System Information" >> "$report"
sudo dmidecode -t system >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> Hostname" >> "$report"
hostname >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> CPU Information" >> "$report"
lscpu >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> CPU Usage" >> "$report"
top -bn1 >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> Memory Information" >> "$report"
sudo dmidecode -t memory >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> Memory Usage" >> "$report"
free -h >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"

echo "--> Disk Usage" >> "$report"
df -h >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"
echo "--> Network Statistics" >> "$report"

echo "--> Checking which doors exist and whether they are open (UP) or closed (DOWN).:" >> "$report"
ip link >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"
echo "--> NETWORK INFORMATION" >> "$report"
ip addr >> "$report"
echo "" >> "$report"
echo "---------------------------------------------------------------" >> "$report"
echo "System report generated successfully!"
echo "Report saved in $report"
