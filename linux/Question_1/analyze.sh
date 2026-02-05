#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi
path=$1
if [ -f "$path" ]; then
    wc "$path"
elif [ -d "$path" ]; then
    echo "Total files: $(ls -A "$path" | wc -l)"
    echo "Total .txt files: $(ls -A "$path"/*.txt 2>/dev/null | wc -l)"
else
    echo "Error: The path '$path' does not exist or is invalid."
    exit 1
fi