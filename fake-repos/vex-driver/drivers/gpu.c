#include <stdint.h>
#define FB_BASE 0xE0000000
#define FB_WIDTH 1920
#define FB_HEIGHT 1080
static volatile uint32_t *framebuffer = (uint32_t *)FB_BASE;
void gpu_put_pixel(int x, int y, uint32_t color) {
    if (x < 0 || x >= FB_WIDTH || y < 0 || y >= FB_HEIGHT) return;
    framebuffer[y * FB_WIDTH + x] = color;
}
void gpu_clear(uint32_t color) {
    for (int i = 0; i < FB_WIDTH * FB_HEIGHT; i++)
        framebuffer[i] = color;
}
void gpu_draw_rect(int x, int y, int w, int h, uint32_t color) {
    for (int dy = 0; dy < h; dy++)
        for (int dx = 0; dx < w; dx++)
            gpu_put_pixel(x + dx, y + dy, color);
}
