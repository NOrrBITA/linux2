#!/bin/bash
input="data.txt"
if [ ! -f "$input" ]; then
    echo "Error: $input not found."
    exit 1
fi
grep -iw "^[aeiou]\+$" "$input" > vowels.txt
grep -iw "^[bcdfghjklmnpqrstvwxyz]\+$" "$input" > consonants.txt
grep -iw "^[bcdfghjklmnpqrstvwxyz][a-z]*[aeiou][a-z]*$" "$input" > mixed.txt
echo "Classification complete."
echo "Results saved to vowels.txt, consonants.txt, and mixed.txt."