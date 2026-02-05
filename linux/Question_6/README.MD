Task 6: Text Metrics and Word Analysis

Command: chmod +x metrics.sh

Explanation: I modified the file permissions to allow the script to be executed within the terminal environment.

Command: ./metrics.sh

Explanation: I ran the script to process the text file and calculate the longest, shortest, and average word lengths along with unique word counts.

Command: tr -sc 'A-Za-z' '\n' < input.txt

Explanation: I used the translate command to clean the input file by replacing non-alphabetic characters with newlines, creating a clean list of words for analysis.