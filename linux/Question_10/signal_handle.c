#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/wait.h>

void handle_signal(int sig) {
    if (sig == SIGTERM) {
        printf("\nParent received SIGTERM from first child. Handling gracefully...\n");
    } else if (sig == SIGINT) {
        printf("\nParent received SIGINT from second child. Exiting now.\n");
        exit(0);
    }
}

int main() {
    signal(SIGTERM, handle_signal);
    signal(SIGINT, handle_signal);

    pid_t child1 = fork();
    if (child1 == 0) {
        sleep(5);
        kill(getppid(), SIGTERM);
        exit(0);
    }

    pid_t child2 = fork();
    if (child2 == 0) {
        sleep(10);
        kill(getppid(), SIGINT);
        exit(0);
    }

    printf("Parent process (PID: %d) is running indefinitely...\n", getpid());
    while (1) {
        pause();
    }

    return 0;
}