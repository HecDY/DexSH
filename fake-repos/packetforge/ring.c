#include "ring.h"
#include <stdatomic.h>

struct ring {
    struct packet *slots;
    uint32_t mask;
    _Atomic uint32_t head;
    _Atomic uint32_t tail;
};

int ring_push(struct ring *r, struct packet *pkt)
{
    uint32_t tail = atomic_load_explicit(&r->tail, memory_order_relaxed);
    uint32_t next = (tail + 1) & r->mask;
    if (next == atomic_load_explicit(&r->head, memory_order_acquire))
        return -ENOSPC;
    r->slots[tail] = *pkt;
    atomic_store_explicit(&r->tail, next, memory_order_release);
    return 0;
}

int ring_pop(struct ring *r, struct packet *out)
{
    uint32_t head = atomic_load_explicit(&r->head, memory_order_relaxed);
    if (head == atomic_load_explicit(&r->tail, memory_order_acquire))
        return -EAGAIN;
    *out = r->slots[head];
    atomic_store_explicit(&r->head, (head + 1) & r->mask,
                          memory_order_release);
    return 0;
}
