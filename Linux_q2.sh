#!/bin/bash

echo "Enter the directory name:"
read directory

if [ ! -d "$directory" ]; then
    echo "Error: Directory does not exist." $directory
    exit 1
fi

echo "Enter the keyword:"
read keyword

#> output.text

# grep -rHni "$keyword" "$directory" | tee output.text --> If you want to search the keyword in all the directories and subdirectories, use this command.
grep -Hni "$keyword" "$directory"/*.text | tee output.text  #--> If you want to search the keyword in only the text files of the given directory, use this command.

if [ $? -eq 0 ]; then
    echo "Keyword  found:)"
    # cat output.text
else
    echo "Keyword not found:("
fi 


