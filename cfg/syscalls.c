
// You could also include the syscall prototypes for documentation,
// though they're not strictly necessary
#include "syscalls.h"

// These are required by Newlib-nano to link successfully
int _close(int file) {
    (void) file;
    return -1;
}

int _fstat(int file, struct stat *st) {
    (void) file;
    (void) st;
    st->st_mode = S_IFCHR;
    return 0;
}

int _isatty(int file) {
    (void) file;
    return 1;
}

int _lseek(int file, int ptr, int dir) {
    (void) file;
    (void) ptr;
    (void) dir;
    return 0;
}

int _read(int file, char *ptr, int len) {
    (void) file;
    (void) ptr;
    (void) len;
    return 0;
}

int _write(int file, char *ptr, int len) {
    (void) file;
    (void) ptr;
    (void) len;
    // This is where you would eventually add your UART_send logic
    // for now, we just return the length to pretend it worked.
    return len;
}

void _exit(int status) {
    (void) status;
    while (1); // Halt the system
}

// // Required for heap allocation (malloc)
// caddr_t _sbrk(int incr) {
//     extern char _end; // Defined by the linker script
//     static char *heap_end;
//     char *prev_heap_end;

//     if (heap_end == 0) {
//         heap_end = &_end;
//     }

//     prev_heap_end = heap_end;
//     heap_end += incr;

//     return (caddr_t) prev_heap_end;
// }
