#include "inode.h"
#include "bitmap.h"

static uint8_t block_bitmap[BITMAP_SIZE];

int alloc_block(void)
{
    for (int i = 0; i < BITMAP_SIZE; i++) {
        if (block_bitmap[i] == 0xff)
            continue;
        for (int bit = 0; bit < 8; bit++) {
            if (!(block_bitmap[i] & (1 << bit))) {
                block_bitmap[i] |= (1 << bit);
                return i * 8 + bit;
            }
        }
    }
    return -ENOSPC;
}

void free_block(int blk)
{
    block_bitmap[blk / 8] &= ~(1 << (blk % 8));
}
