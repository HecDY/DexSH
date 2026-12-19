#include "cpu.h"

struct modrm {
    int mod;
    int reg;
    int rm;
};

static struct modrm parse_modrm(uint8_t byte)
{
    struct modrm m;
    m.mod = (byte >> 6) & 0x03;
    m.reg = (byte >> 3) & 0x07;
    m.rm  = byte & 0x07;
    return m;
}

uint16_t effective_addr(struct cpu *cpu, struct modrm m)
{
    static const int base_reg[8] = { BX, BX, BP, BP, SI, DI, BP, BX };
    static const int index_reg[8] = { SI, DI, SI, DI, -1, -1, -1, -1 };
    uint16_t addr = cpu->regs[base_reg[m.rm]];
    if (index_reg[m.rm] >= 0)
        addr += cpu->regs[index_reg[m.rm]];
    if (m.mod == 1)
        addr += (int8_t)fetch8(cpu);
    else if (m.mod == 2)
        addr += fetch16(cpu);
    return addr;
}
