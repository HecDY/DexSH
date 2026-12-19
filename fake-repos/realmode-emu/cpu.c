#include "cpu.h"
#include "memory.h"

int cpu_step(struct cpu *cpu)
{
    uint8_t op = mem_read8(cpu->cs * 16 + cpu->ip);
    cpu->ip++;

    switch (op) {
    case 0x90: /* NOP */
        break;
    case 0xb8: /* MOV AX, imm16 */
        cpu->ax = mem_read16(cpu->cs * 16 + cpu->ip);
        cpu->ip += 2;
        break;
    case 0x40: /* INC AX */
        cpu->ax++;
        update_flags(cpu, cpu->ax);
        break;
    case 0xf4: /* HLT */
        cpu->halted = 1;
        break;
    default:
        return decode_modrm(cpu, op);
    }
    cpu->cycles++;
    return 0;
}
