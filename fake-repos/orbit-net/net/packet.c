#include <stdint.h>
#include <string.h>
#define MAX_PACKET_SIZE 1500
typedef struct {
    uint32_t src_ip;
    uint32_t dst_ip;
    uint16_t length;
    uint16_t checksum;
    uint8_t payload[MAX_PACKET_SIZE];
} packet_t;
static uint16_t calc_checksum(const uint8_t *data, size_t len) {
    uint32_t sum = 0;
    for (size_t i = 0; i + 1 < len; i += 2)
        sum += (data[i] << 8) | data[i + 1];
    while (sum >> 16) sum = (sum & 0xFFFF) + (sum >> 16);
    return (uint16_t)~sum;
}
int packet_send(packet_t *pkt) {
    if (pkt->length > MAX_PACKET_SIZE) return -1;
    pkt->checksum = calc_checksum(pkt->payload, pkt->length);
    return nic_transmit(pkt, sizeof(packet_t));
}
