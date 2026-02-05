#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int n = 3;
    pid_t pid;

    for (int i = 0; i < n; i++) {
        pid = fork();

        if (pid < 0) {
            perror("Fork failed");
            exit(1);
        } else if (pid == 0) {
            printf("Child process %d (PID: %d) started.\n", i + 1, getpid());
            sleep(2);
            exit(0);
        }
    }

    for (int i = 0; i < n; i++) {
        pid_t terminated_pid = wait(NULL);
        printf("Parent cleaned up child with PID: %d\n", terminated_pid);
    }

    printf("All children cleaned up. No zombies remaining.\n");
    return 0;
}