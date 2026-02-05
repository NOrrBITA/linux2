#!/bin/bash
dirA="dirA"
dirB="dirB"
echo "Files present only in $dirA:"
comm -23 <(ls "$dirA" | sort) <(ls "$dirB" | sort)
echo ""
echo "Files present only in $dirB:"
comm -13 <(ls "$dirA" | sort) <(ls "$dirB" | sort)
echo ""
echo "Checking common files for content matches:"
for file in $(comm -12 <(ls "$dirA" | sort) <(ls "$dirB" | sort)); do
    if cmp -s "$dirA/$file" "$dirB/$file"; then
        echo "$file: Contents match"
    else
        echo "$file: Contents differ"
    fi
done