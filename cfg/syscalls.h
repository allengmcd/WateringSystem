#ifndef SYSCALLS_H
#define SYSCALLS_H


// You could also include the syscall prototypes for documentation,
// though they're not strictly necessary
#include <stdint.h>
#include <sys/stat.h>

// These are required by Newlib-nano to link successfully
int _close(int file);
int _fstat(int file, struct stat *st);
int _isatty(int file);
int _lseek(int file, int ptr, int dir);
int _read(int file, char *ptr, int len);
int _write(int file, char *ptr, int len);
void _exit(int status);
// // Required for heap allocation (malloc)
// caddr_t _sbrk(int incr);

#endif /* SYSCALLS_H */