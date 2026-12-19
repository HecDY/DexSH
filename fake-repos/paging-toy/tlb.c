#include "tlb.h"

#define TLB_ENTRIES 64

struct tlb_entry {
    uint64_t vpn;
    uint64_t ppn;
    int valid;
};

static struct tlb_entry tlb[TLB_ENTRIES];

uint64_t tlb_lookup(uint64_t vaddr)
{
    uint64_t vpn = vaddr >> 12;
    struct tlb_entry *e = &tlb[vpn % TLB_ENTRIES];
    if (e->valid && e->vpn == vpn) {
        tlb_stats.hits++;
        return (e->ppn << 12) | (vaddr & 0xfff);
    }
    tlb_stats.misses++;
    return TLB_MISS;
}

void tlb_flush_all(void)
{
    for (int i = 0; i < TLB_ENTRIES; i++)
        tlb[i].valid = 0;
}
