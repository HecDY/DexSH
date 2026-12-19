#include <stdint.h>
#include <stddef.h>
#define MAX_ROUTES 128
typedef struct {
    uint32_t network;
    uint32_t mask;
    uint32_t gateway;
    uint8_t interface_id;
} route_t;
static route_t routes[MAX_ROUTES];
static int route_count;
void route_add(uint32_t net, uint32_t mask, uint32_t gw, uint8_t iface) {
    if (route_count >= MAX_ROUTES) return;
    routes[route_count++] = (route_t){net, mask, gw, iface};
}
route_t *route_lookup(uint32_t dst_ip) {
    route_t *best = NULL;
    for (int i = 0; i < route_count; i++) {
        if ((dst_ip & routes[i].mask) != routes[i].network) continue;
        if (!best || routes[i].mask > best->mask) best = &routes[i];
    }
    return best;
}
