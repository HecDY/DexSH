#include <stdint.h>
#define KBD_DATA_PORT 0x60
#define KBD_STATUS_PORT 0x64
static const char scancode_map[128] = {
    0, 27, '1','2','3','4','5','6','7','8','9','0','-','=','\b','\t',
    'q','w','e','r','t','y','u','i','o','p','[',']','\n',0,'a','s',
    'd','f','g','h','j','k','l',';','\'','`',0,'\\','z','x','c','v',
    'b','n','m',',','.','/',0,'*',0,' '
};
static inline uint8_t inb(uint16_t port) {
    uint8_t value;
    __asm__ volatile ("inb %1, %0" : "=a"(value) : "Nd"(port));
    return value;
}
void keyboard_irq_handler(void) {
    uint8_t scancode = inb(KBD_DATA_PORT);
    if (scancode & 0x80) return;
    char key = scancode_map[scancode];
    if (key) tty_putc(key);
}
