#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide a directory path."
    exit 1
fi
dir_path=$1
if [ ! -d "$dir_path" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi
mkdir -p "$dir_path/backup"
echo "Script PID: $$"
for file in "$dir_path"/*; do
    if [ -f "$file" ]; then
        mv "$file" "$dir_path/backup/" &
        echo "Moving $(basename "$file") - PID: $!"
    fi
done
wait
echo "All background move operations completed."