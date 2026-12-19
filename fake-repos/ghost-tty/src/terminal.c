#include <string.h>
#include "tty.h"
#define BUFFER_SIZE 8192
static char ring_buffer[BUFFER_SIZE];
static int head, tail;
static int escape_state;
void tty_putc(char c) {
    if (escape_state == 1) {
        if (c == '[') { escape_state = 2; return; }
        escape_state = 0;
    }
    if (c == '\033') { escape_state = 1; return; }
    ring_buffer[head] = c;
    head = (head + 1) % BUFFER_SIZE;
    if (head == tail) tail = (tail + 1) % BUFFER_SIZE;
}
int tty_available(void) {
    return (head - tail + BUFFER_SIZE) % BUFFER_SIZE;
}
