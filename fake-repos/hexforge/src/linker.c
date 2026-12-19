#include <elf.h>
#include <stdio.h>
#include <string.h>
static int check_elf_magic(const unsigned char *ident) {
    return ident[EI_MAG0] == ELFMAG0 && ident[EI_MAG1] == ELFMAG1 &&
           ident[EI_MAG2] == ELFMAG2 && ident[EI_MAG3] == ELFMAG3;
}
uintptr_t align_up(uintptr_t addr, uintptr_t alignment) {
    return (addr + alignment - 1) & ~(alignment - 1);
}
int link_object(const char *path, uintptr_t base_addr) {
    FILE *f = fopen(path, "rb");
    if (!f) return -1;
    Elf64_Ehdr header;
    fread(&header, sizeof(header), 1, f);
    if (!check_elf_magic(header.e_ident)) { fclose(f); return -2; }
    printf("linking %s at 0x%lx\n", path, base_addr);
    fclose(f);
    return 0;
}
