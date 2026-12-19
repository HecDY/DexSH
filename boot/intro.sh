#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/palette.sh"
clear
printf "${CYAN}"
cat "$ROOT/assets/logo.txt"
printf "${RESET}\n"
if command -v figlet >/dev/null && command -v lolcat >/dev/null; then
  figlet -f slant DexSH | lolcat -a -d 1 -s 100
elif command -v figlet >/dev/null; then
  printf "${MAGENTA}${BOLD}"
  figlet -f slant DexSH
  printf "${RESET}"
else
  printf "${MAGENTA}${BOLD}DexSH${RESET}\n"
fi
sleep 1
