Task 9: Zombie Process Prevention in C

Command: gcc zombie_prevent.c -o zombie_prevent

Explanation: I used the GNU Compiler Collection to compile the C source code into an executable file named zombie_prevent.

Command: ./zombie_prevent

Explanation: I ran the compiled program to observe the creation of child processes and verify that the parent successfully cleans them up.

Command: wait(NULL)

Explanation: I implemented this system call in the code to force the parent process to wait for child termination, which prevents the children from entering a zombie state.