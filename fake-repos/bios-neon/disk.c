#include "bios.h"
#include "ata.h"

struct chs {
    int cyl;
    int head;
    int sector;
};

static struct chs lba_to_chs(uint32_t lba)
{
    struct chs c;
    c.sector = (lba % 63) + 1;
    c.head = (lba / 63) % 16;
    c.cyl = lba / (63 * 16);
    return c;
}

int int13_read(uint8_t drive, uint32_t lba, int count, void *buf)
{
    if (drive & 0x80)
        return ata_read_sectors(lba, count, buf);
    struct chs c = lba_to_chs(lba);
    return floppy_read(c.cyl, c.head, c.sector, count, buf);
}
