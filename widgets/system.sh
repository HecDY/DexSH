#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
source "$ROOT/lib/utils.sh"
while true; do
  clear
  title "SYSTEM // TELEMETRY"
  if command -v fastfetch >/dev/null; then
    fastfetch --logo none --structure Title:Separator:OS:Kernel:Uptime:CPU:Memory:Swap:Disk:LocalIp
  else
    uname -sr; free -h; df -h /
  fi
  echo
  title "TOP CPU"
  printf "${CYAN}"
  ps -eo pid,pcpu,pmem,comm --sort=-pcpu | head -n 7
  printf "${RESET}"
  echo
  route="$(ip route show default 2>/dev/null | head -n 1)"
  gateway="$(echo "$route" | awk '{print $3}')"
  iface="$(echo "$route" | awk '{print $5}')"
  title "NET // ${iface:-offline}"
  if [ -n "$iface" ]; then
    ipaddr="$(ip -4 -o addr show dev "$iface" 2>/dev/null | awk '{print $4}' | cut -d/ -f1)"
    rx="$(numfmt --to=iec "$(cat /sys/class/net/$iface/statistics/rx_bytes 2>/dev/null || echo 0)")"
    tx="$(numfmt --to=iec "$(cat /sys/class/net/$iface/statistics/tx_bytes 2>/dev/null || echo 0)")"
    printf "${CYAN}%-10s${RESET} %s\n" "IP:" "$ipaddr"
    printf "${CYAN}%-10s${RESET} %s\n" "Gateway:" "$gateway"
    printf "${CYAN}%-10s${RESET} ${GREEN}%s${RESET}  ${CYAN}TX:${RESET} ${MAGENTA}%s${RESET}\n" "RX:" "$rx" "$tx"
    ms="$(ping -c 1 -W 1 "$gateway" 2>/dev/null | sed -n 's/.*time=\([0-9.]*\) ms.*/\1/p')"
    if [ -n "$ms" ]; then
      printf "${CYAN}%-10s${RESET} ${GREEN}%s ms${RESET}\n" "Ping:" "$ms"
    else
      printf "${CYAN}%-10s${RESET} ${RED}timeout${RESET}\n" "Ping:"
    fi
  else
    printf "${RED}sem rota padrao, rede offline${RESET}\n"
  fi
  sleep "$REFRESH_SYSTEM"
done
