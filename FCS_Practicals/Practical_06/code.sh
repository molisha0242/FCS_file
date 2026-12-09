#!/bin/bash
# Practical 6: Linux memory management - free, vmstat, sbrk(), malloc()

# Baseline memory inspection
free -h
vmstat 1 3

##### sbrk_demo.c #####
cat > sbrk_demo.c <<'EOF'
#include <stdio.h>  // For printf()
#include <unistd.h> // For sbrk()
#include <stdint.h> // For intptr_t

int main() {
    // Retrieve current program break
    void *current_brk = sbrk(0);
    printf("[START] Current Program Break: %p\n", current_brk);

    // Expand heap by 128 KB (131072 bytes)
    intptr_t increment = 131072;
    void *previous_brk = sbrk(increment);
    void *new_brk = sbrk(0);

    printf("[AFTER sbrk(+128KB)]\n");
    printf(" Previous Break : %p\n", previous_brk);
    printf(" New Break      : %p\n", new_brk);
    printf(" Address Offset : %ld bytes\n", (char *)new_brk - (char *)previous_brk);

    // Contract heap back to original break position
    sbrk(-increment);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
EOF

gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

##### malloc_threshold.c (heap vs mmap) #####
cat > malloc_threshold.c <<'EOF'
#include <stdio.h>  // For printf() and perror()
#include <stdlib.h> // For malloc(), free(), size_t, and NULL
#include <unistd.h> // For getpid()
#include <malloc.h> // For mallopt() and M_MMAP_THRESHOLD

int main() {
    // Explicitly set the mmap threshold to 128 KB (131072 bytes) for deterministic behavior
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n\n", getpid());

    // --- 1. Small Allocation (< 128 KB) ---
    size_t small_size = 10 * 1024; // 10 KB
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (small_ptr == NULL) {
        perror("Small allocation failed");
        return 1;
    }
    printf(" Address: %p (Allocated via Heap/brk)\n\n", small_ptr);

    // --- 2. Large Allocation (>= 128 KB) ---
    size_t large_size = 500 * 1024; // 500 KB
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (large_ptr == NULL) {
        perror("Large allocation failed");
        free(small_ptr);
        return 1;
    }
    printf(" Address: %p (Allocated via mmap)\n\n", large_ptr);

    // --- 3. Freeing Memory ---
    printf("3. Freeing Small Allocation...\n");
    free(small_ptr); // Returned to malloc pool (brk unchanged)
    printf("4. Freeing Large Allocation...\n");
    free(large_ptr); // Returned immediately to OS via munmap()
    return 0;
}
EOF

gcc -Wall malloc_threshold.c -o malloc_threshold
./malloc_threshold
# strace -e trace=brk,mmap,munmap ./malloc_threshold    # observe brk vs mmap calls

##### memory_demo.c (RSS vs VIRT using /proc/[pid]/maps and pmap) #####
cat > memory_demo.c <<'EOF'
#include <stdio.h>  // For printf(), getchar(), and perror()
#include <stdlib.h> // For malloc(), free(), and size_t
#include <string.h> // For memset()
#include <unistd.h> // For getpid()

int main() {
    printf("Process PID: %d\n", getpid());
    printf("Press ENTER to allocate virtual memory...");
    getchar();

    size_t size = 100 * 1024 * 1024; // 100 MB
    char *buffer = (char *)malloc(size);
    if (buffer == NULL) {
        perror("Memory allocation failed");
        return 1;
    }
    printf("[MALLOC COMPLETE] Allocated 100MB Virtual Memory.\n");
    printf("Press ENTER to touch physical memory (trigger page faults)...");
    getchar();

    // Write data to trigger physical page allocation (Demand Paging)
    memset(buffer, 'A', size);
    printf("[TOUCH COMPLETE] Written to 100MB Physical Memory.\n");
    printf("Press ENTER to exit...");
    getchar();

    free(buffer);
    return 0;
}
EOF

gcc -Wall memory_demo.c -o memory_demo
./memory_demo
# In another terminal while it runs:
#   pmap -x <PID>
#   cat /proc/<PID>/maps
