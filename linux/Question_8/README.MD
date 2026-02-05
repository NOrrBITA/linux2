Task 8: Background Processing and PID Management

Command: chmod +x bg_move.sh

Explanation: I assigned execution privileges to the script to allow it to run and manage background tasks.

Command: ./bg_move.sh my_docs

Explanation: I executed the script with a directory argument to trigger the background move operations for all files within that folder.

Command: wait

Explanation: I used the wait command within the script to ensure the shell pauses until all background moving processes have finished their execution.