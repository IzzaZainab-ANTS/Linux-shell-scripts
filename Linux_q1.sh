#!/bin/bash
#-----------------------------------------------------------------------------------------
# This part of script is for taking the input arguments through read command and checking the number of arguments passed to the script and validating them.

# echo "Enter the names of source and backup directories and also the compression option(yes/no)
# Disclaimer! each input should be separated by a space:"

# read source backup choice
# if [ $# -ne 3 ]; then
#     echo "oops Error!! Invalid number of arguments."
#     exit 1
# fi
# -----------------------------------------------------------------------------------------
# This part of script is for taking the input arguments through CLI and checking the number of arguments passed to the script and validating them. 
if [ $# -ne 3 ]; then
    echo "oops Error!! Invalid number of arguments."
    exit 1
fi
source=$1
backup=$2
choice=$3

if [ ! -d "$source" ]; then
    echo "Oops error! "$source "directory does not exist."
    exit 1
fi 

mkdir -p "$backup"
cp -r "$source"/* "$backup"

if [ $? -ne 0 ]; then
    echo "oops Error!! Backup failed."
    exit 1
fi

# echo "Do you want to compress the backup file? what say? (yes or no)"
# read choice

if [ "$choice" = "yes" ]; then
    tar -cjf backup.tar.bz2  $backup

    if [ $? -eq 0 ]; then 
        echo "Backup compressed successfully *-*"
    else 
        echo "Compression failed..."
    fi
fi

