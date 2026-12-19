#include "ept.h"
#include "mm.h"

#define EPT_READ  (1ULL << 0)
#define EPT_WRITE (1ULL << 1)
#define EPT_EXEC  (1ULL << 2)

int ept_map_page(struct ept *ept, u64 gpa, u64 hpa, u64 flags)
{
    u64 *pml4 = ept->root;
    u64 *pdpt = walk_or_alloc(pml4, (gpa >> 39) & 0x1ff);
    u64 *pd   = walk_or_alloc(pdpt, (gpa >> 30) & 0x1ff);
    u64 *pt   = walk_or_alloc(pd,   (gpa >> 21) & 0x1ff);
    if (!pt)
        return -ENOMEM;
    pt[(gpa >> 12) & 0x1ff] = (hpa & PAGE_MASK) | flags | EPT_READ;
    invlpg_ept(ept, gpa);
    return 0;
}
