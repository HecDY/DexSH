#include "malloc.h"
#include <stdint.h>

struct block {
    size_t size;
    struct block *next;
    int free;
};

static struct block *heap_head;

static struct block *split_block(struct block *b, size_t size)
{
    struct block *rest = (void *)((char *)b + sizeof(*b) + size);
    rest->size = b->size - size - sizeof(*b);
    rest->next = b->next;
    rest->free = 1;
    b->size = size;
    b->next = rest;
    return b;
}

void *malloc(size_t size)
{
    size = (size + 15) & ~15;
    for (struct block *b = heap_head; b; b = b->next) {
        if (b->free && b->size >= size) {
            if (b->size > size + sizeof(*b) + 16)
                split_block(b, size);
            b->free = 0;
            return (void *)(b + 1);
        }
    }
    return grow_heap(size);
}
