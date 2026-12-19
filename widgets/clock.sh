#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
if [ -z "${CLOCK_COLOR:-}" ] || [ "$CLOCK_COLOR" = "auto" ]; then
  CLOCK_COLOR="$THEME_CLOCK"
fi
while true; do
  if command -v tty-clock >/dev/null; then
    tty-clock -s -c -b -x -C "$CLOCK_COLOR"
  else
    clear
    printf "${CYAN}${BOLD}%s${RESET}\n" "$(date '+%H:%M:%S')"
    printf "${DIM}instala o tty-clock: sudo apt install tty-clock${RESET}\n"
    sleep 1
  fi
  sleep 1
done
