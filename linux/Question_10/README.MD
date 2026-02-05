Task 10: Signal Handling and Process Communication

Command: gcc signal_handle.c -o signal_handle

Explanation: I compiled the C program using the GCC compiler to create an executable that manages signals between parent and child processes.

Command: ./signal_handle

Explanation: I executed the program and observed the parent process waiting indefinitely until it received specific signals from its children.

Command: kill(getppid(), SIGTERM)

Explanation: I used this system call within the child process to send a termination signal to the parent after a specific time delay.