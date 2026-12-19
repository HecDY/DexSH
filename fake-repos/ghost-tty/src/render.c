#include <stdio.h>
#include "tty.h"
static cell_t *screen;
static int screen_cols, screen_rows;
void tty_flush(void) {
    for (int y = 0; y < screen_rows; y++) {
        for (int x = 0; x < screen_cols; x++) {
            cell_t *cell = &screen[y * screen_cols + x];
            if (!cell->dirty) continue;
            printf("\033[%d;%dH\033[38;5;%dm%c", y + 1, x + 1, cell->fg, cell->ch);
            cell->dirty = 0;
        }
    }
    fflush(stdout);
}
void tty_mark_all_dirty(void) {
    for (int i = 0; i < screen_cols * screen_rows; i++)
        screen[i].dirty = 1;
}
