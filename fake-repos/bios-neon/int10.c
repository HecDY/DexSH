#include "bios.h"
#include "vga.h"

#define VGA_MEM ((volatile uint8_t *)0xa0000)

void int10_set_mode(uint8_t mode)
{
    if (mode == 0x13) {
        vga_write_regs(mode13h_regs);
        bios_data->video_mode = mode;
        bios_data->cols = 320;
        bios_data->rows = 200;
    }
}

void int10_put_pixel(int x, int y, uint8_t color)
{
    if (x < 0 || x >= 320 || y < 0 || y >= 200)
        return;
    VGA_MEM[y * 320 + x] = color;
}

void int10_teletype(char c)
{
    if (c == '\n') {
        bios_data->cursor_row++;
        bios_data->cursor_col = 0;
        return;
    }
    vga_put_char(bios_data->cursor_col, bios_data->cursor_row, c);
    bios_data->cursor_col++;
}
