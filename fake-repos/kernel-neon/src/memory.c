#include <stdint.h>
#include <stddef.h>
#define PAGE_SIZE 4096
#define MAX_PAGES 32768
static uint32_t page_bitmap[MAX_PAGES / 32];
static uintptr_t heap_base = 0x100000;
void *page_alloc(void) {
    for (int i = 0; i < MAX_PAGES / 32; i++) {
        if (page_bitmap[i] == 0xFFFFFFFF) continue;
        for (int bit = 0; bit < 32; bit++) {
            if (page_bitmap[i] & (1u << bit)) continue;
            page_bitmap[i] |= (1u << bit);
            return (void *)(heap_base + ((i * 32 + bit) * PAGE_SIZE));
        }
    }
    return NULL;
}
void page_free(void *ptr) {
    uintptr_t page = ((uintptr_t)ptr - heap_base) / PAGE_SIZE;
    page_bitmap[page / 32] &= ~(1u << (page % 32));
}
