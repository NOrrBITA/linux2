Task 5: Directory Comparison and Content Validation

Command: chmod +x sync.sh

Explanation: I granted execute permissions to the sync script so it can be run from the command line.

Command: ./sync.sh

Explanation: I executed the comparison logic to identify which files were unique to each directory and which common files had matching data.

Command: cmp -s dirA/file1.txt dirB/file1.txt

Explanation: I used the compare command to silently check for byte-by-byte differences between two files of the same name.