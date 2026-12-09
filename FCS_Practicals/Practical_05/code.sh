#!/bin/bash
# Practical 5: Process creation and management - fork(), exec(), wait()

##### fork_demo.c #####
cat > fork_demo.c <<'EOF'
#include <stdio.h>     // For printf() and perror()
#include <stdlib.h>    // For exit() and EXIT_FAILURE
#include <unistd.h>    // For fork(), getpid(), and getppid()
#include <sys/types.h> // For pid_t

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        // Child execution path
        printf("[CHILD] PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
    } else {
        // Parent execution path
        printf("[PARENT] PID: %d | Spawned Child PID: %d\n", getpid(), pid);
    }
    return 0;
}
EOF

gcc -Wall fork_demo.c -o fork_demo
./fork_demo

##### exec_demo.c #####
cat > exec_demo.c <<'EOF'
#include <stdio.h>     // For printf() and perror()
#include <stdlib.h>    // For exit() and EXIT_FAILURE
#include <unistd.h>    // For fork() and execlp()
#include <sys/types.h> // For pid_t

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        // execlp replaces child code. Arguments: (file, arg0, arg1, ..., NULL)
        execlp("ls", "ls", "-l", NULL);
        // Reached ONLY if execlp fails
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Parent continuing execution...\n");
    }
    return 0;
}
EOF

gcc -Wall exec_demo.c -o exec_demo
./exec_demo

##### wait_demo.c #####
cat > wait_demo.c <<'EOF'
#include <stdio.h>     // For printf() and perror()
#include <stdlib.h>    // For exit() and EXIT_FAILURE
#include <unistd.h>    // For fork() and sleep()
#include <sys/types.h> // For pid_t
#include <sys/wait.h>  // For wait(), WIFEXITED(), and WEXITSTATUS()

int main() {
    int status;
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Working... sleeping for 2 seconds.\n");
        sleep(2);
        printf("[CHILD] Exiting with status code 42.\n");
        exit(42);
    } else {
        printf("[PARENT] Waiting for child (PID: %d) to complete...\n", pid);
        pid_t terminated_child = wait(&status);
        if (WIFEXITED(status)) {
            printf("[PARENT] Child PID %d finished normally with exit code: %d\n",
                   terminated_child, WEXITSTATUS(status));
        }
    }
    return 0;
}
EOF

gcc -Wall wait_demo.c -o wait_demo
./wait_demo
