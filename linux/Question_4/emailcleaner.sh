#!/bin/bash
input="emails.txt"
pattern="^[a-zA-Z0-9]\+@[a-zA-Z]\+\.com$"
grep "$pattern" "$input" | sort | uniq > valid.txt
grep -v "$pattern" "$input" > invalid.txt
echo "Email processing complete."
echo "Valid emails saved to valid.txt (duplicates removed)."
echo "Invalid emails saved to invalid.txt."