#ifndef TTY_H
#define TTY_H
#include <stdint.h>
typedef struct {
    char ch;
    uint8_t fg;
    uint8_t bg;
    uint8_t dirty;
} cell_t;
void tty_init(int cols, int rows);
void tty_putc(char c);
void tty_set_color(uint8_t fg, uint8_t bg);
void tty_flush(void);
#endif
