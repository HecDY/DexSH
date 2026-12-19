#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
while true; do
  clear
  printf "${MAGENTA}${BOLD}"
  figlet -f slant "$HEADER_TEXT" 2>/dev/null || echo "$HEADER_TEXT"
  printf "${RESET}"
  mem="$(free | awk '/^Mem/ {printf "%.0f%%", $3/$2*100}')"
  printf "${CYAN}%s${RESET}  ${GREEN}%s${RESET}  load: ${YELLOW}%s${RESET}  mem: ${MAGENTA}%s${RESET}\n" \
    "$(date '+%d/%m/%Y %H:%M:%S')" "$(uptime -p)" "$(cut -d' ' -f1-3 /proc/loadavg)" "$mem"
  sleep 1
done
