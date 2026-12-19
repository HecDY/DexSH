#include "opcode.h"

const struct opcode_entry opcode_table[256] = {
     = { "ADD",  OP_RM8_R8,   2 },
     = { "ADD",  OP_RM16_R16, 2 },
     = { "PUSH", OP_R16,      1 },
     = { "POP",  OP_R16,      1 },
     = { "JE",   OP_REL8,     2 },
     = { "JNE",  OP_REL8,     2 },
     = { "MOV",  OP_RM8_R8,   2 },
     = { "MOV",  OP_RM16_R16, 2 },
     = { "MOV",  OP_R16_IMM,  3 },
     = { "INT",  OP_IMM8,     2 },
     = { "CALL", OP_REL16,    3 },
     = { "RET",  OP_NONE,     1 },
     = { "HLT",  OP_NONE,     1 },
};

const struct opcode_entry *opcode_lookup(uint8_t op)
{
    const struct opcode_entry *e = &opcode_table[op];
    return e->mnemonic ? e : NULL;
}
