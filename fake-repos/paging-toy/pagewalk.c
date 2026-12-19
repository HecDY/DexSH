#include "paging.h"

#define PTE_PRESENT (1ULL << 0)
#define PTE_WRITE   (1ULL << 1)
#define PTE_USER    (1ULL << 2)

uint64_t page_walk(uint64_t cr3, uint64_t vaddr)
{
    uint64_t *pml4 = phys_to_virt(cr3 & PAGE_MASK);
    uint64_t e = pml4[(vaddr >> 39) & 0x1ff];
    if (!(e & PTE_PRESENT))
        return PAGE_FAULT;

    uint64_t *pdpt = phys_to_virt(e & PAGE_MASK);
    e = pdpt[(vaddr >> 30) & 0x1ff];
    if (!(e & PTE_PRESENT))
        return PAGE_FAULT;

    uint64_t *pd = phys_to_virt(e & PAGE_MASK);
    e = pd[(vaddr >> 21) & 0x1ff];
    if (!(e & PTE_PRESENT))
        return PAGE_FAULT;

    uint64_t *pt = phys_to_virt(e & PAGE_MASK);
    e = pt[(vaddr >> 12) & 0x1ff];
    if (!(e & PTE_PRESENT))
        return PAGE_FAULT;

    return (e & PAGE_MASK) | (vaddr & 0xfff);
}
