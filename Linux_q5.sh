#!/bin/bash

echo "Enter the CSV file name:"
read input

if [ ! -f "$input" ]; then
    echo "Error: File does not exist."
    exit 1
fi

if [ ! -r "$input" ]; then
    echo "Error: File is not readable."
    exit 1
fi

output="formatted.csv"
warning="warnings.log"
temp="temp.csv"

> "$output"
> "$warning"
> "$temp"

echo "First Name,Last Name,Full Name,Email,Phone Number,Email Domain" > "$output"

total=0
formatted=0
skipped=0

while IFS=',' read fname lname email phone
do

    total=$((total+1))

    cleanphone=$(echo "$phone" | tr -d ' -')

    
    if [ ${#cleanphone} -ne 10 ]; then

        echo "Warning: Invalid phone number for $fname $lname : $phone" >> "$warning"

        skipped=$((skipped+1))

        continue
    fi

    phone="(${cleanphone:0:3}) ${cleanphone:3:3}-${cleanphone:6:4}"
    fullname="$fname $lname"

    email=$(echo "$email" | tr '[:upper:]' '[:lower:]')

    #domain=$(echo "$email" | cut -d'@' -f2)
    #domain=$(echo "$email" | awk -F'@' '{print $2}')
    echo "$fname,$lname,$fullname,$email,$phone,$domain" >> "$temp"

    formatted=$((formatted+1))

done < <(tail -n +2 "$input")

sort -t',' -k3,3 "$temp" >> "$output"

rm "$temp"

echo "--> Summary Report"
echo "Total rows in input file           : $total"
echo "Rows successfully formatted        : $formatted"
echo "Rows skipped (invalid phone)       : $skipped"
echo "Top 10 Email Domains"




