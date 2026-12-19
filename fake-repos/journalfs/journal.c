#include "journal.h"
#include "crc32.h"

#define JRN_MAGIC 0x4a524e31

int journal_append(struct journal *j, struct txn *txn)
{
    struct jrn_header hdr = {
        .magic = JRN_MAGIC,
        .seq = j->next_seq++,
        .len = txn->len,
        .crc = crc32(txn->data, txn->len),
    };
    if (blk_write(j->dev, j->tail, &hdr, sizeof(hdr)) < 0)
        return -EIO;
    if (blk_write(j->dev, j->tail + 1, txn->data, txn->len) < 0)
        return -EIO;
    blk_flush(j->dev);
    j->tail += 1 + blocks_for(txn->len);
    return 0;
}
