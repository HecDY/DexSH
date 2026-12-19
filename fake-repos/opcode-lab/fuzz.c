#include "fuzz.h"
#include <stdint.h>

static uint32_t rng_state = 0x2545f491;

static uint32_t xorshift(void)
{
    uint32_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    return rng_state = x;
}

void fuzz_mutate(uint8_t *buf, int len)
{
    int flips = 1 + (xorshift() % 8);
    for (int i = 0; i < flips; i++) {
        int pos = xorshift() % len;
        buf[pos] ^= 1 << (xorshift() % 8);
    }
}

int fuzz_run_once(struct cpu *a, struct cpu *b, uint8_t *code, int len)
{
    cpu_load(a, code, len);
    cpu_load(b, code, len);
    for (int i = 0; i < 10000 && !a->halted; i++) {
        cpu_step(a);
        cpu_step(b);
        if (cpu_diff(a, b))
            return FUZZ_DIVERGENCE;
    }
    return FUZZ_OK;
}
