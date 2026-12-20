#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/palette.sh"
source "$ROOT/config/settings.sh"
if [ "${EDITION:-padrao}" = "templeos" ]; then
  printf '\033[48;2;255;255;255m\033[38;2;0;0;0m'
  clear
  printf '\033[38;2;0;0;170m'
  cat "$ROOT/assets/logo.txt"
  printf '\033[38;2;0;0;0m\n'
  if command -v figlet >/dev/null; then
    printf '\033[1;38;2;204;153;0m'
    figlet -f slant DexSH
    printf '\033[22;38;2;0;0;0m'
  else
    printf '\033[1;38;2;204;153;0mDexSH\033[22;38;2;0;0;0m\n'
  fi
  printf '\033[38;2;0;0;170m// TempleOS Edition\033[38;2;0;0;0m\n'
  printf '\033[38;2;0;0;170mC:/Home\033[38;2;204;153;0m >\033[38;2;0;0;0m\n'
  sleep 1.2
  printf '\033[0m'
  exit 0
fi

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
