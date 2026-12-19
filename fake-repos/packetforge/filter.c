#include "filter.h"

#define OP_LD   0x01
#define OP_JEQ  0x02
#define OP_RET  0x03

int filter_run(struct insn *prog, int len, struct packet *pkt)
{
    uint32_t acc = 0;
    for (int pc = 0; pc < len; pc++) {
        struct insn *i = &prog[pc];
        switch (i->op) {
        case OP_LD:
            acc = pkt_read32(pkt, i->k);
            break;
        case OP_JEQ:
            pc += (acc == i->k) ? i->jt : i->jf;
            break;
        case OP_RET:
            return i->k;
        }
    }
    return FILTER_DROP;
}
