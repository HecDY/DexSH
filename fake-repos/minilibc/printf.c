#include "stdio.h"
#include "syscall.h"
#include <stdarg.h>

static int emit(char *buf, int pos, const char *s)
{
    while (*s)
        buf[pos++] = *s++;
    return pos;
}

int printf(const char *fmt, ...)
{
    char buf[1024];
    int pos = 0;
    va_list ap;
    va_start(ap, fmt);
    for (const char *p = fmt; *p; p++) {
        if (*p != '%') {
            buf[pos++] = *p;
        } else if (*(++p) == 's') {
            pos = emit(buf, pos, va_arg(ap, const char *));
        } else if (*p == 'd') {
            pos += itoa(va_arg(ap, int), buf + pos);
        } else if (*p == 'x') {
            pos += itoa_hex(va_arg(ap, unsigned), buf + pos);
        }
    }
    va_end(ap);
    return syscall3(SYS_write, 1, (long)buf, pos);
}
