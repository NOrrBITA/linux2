ask 7: Pattern Matching and Word Classification

Command: chmod +x patterns.sh

Explanation: I updated the script permissions to allow it to be executed as a program in the Linux environment.

Command: ./patterns.sh

Explanation: I ran the script to read the input file and automatically sort words into separate text files based on their vowel and consonant patterns.

Command: grep -iw "^[aeiou]\+$" data.txt

Explanation: I used the grep command with a regular expression to find words consisting entirely of vowels while ignoring case sensitivity.