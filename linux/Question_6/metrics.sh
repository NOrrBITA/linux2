#!/bin/bash
file="input.txt"
if [ ! -f "$file" ]; then
    echo "Error: $file not found."
    exit 1
fi
words=$(tr -sc 'A-Za-z' '\n' < "$file")
echo "Longest word: $(echo "$words" | awk '{ if (length($0) > max) { max = length($0); word = $0 } } END { print word }')"
echo "Shortest word: $(echo "$words" | awk '{ if (min == "" || length($0) < min) { min = length($0); word = $0 } } END { print word }')"
echo "Average word length: $(echo "$words" | awk '{ sum += length($0); count++ } END { if (count > 0) print sum / count; else print 0 }')"
echo "Total number of unique words: $(echo "$words" | sort -u | wc -l)"