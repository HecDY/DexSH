#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/palette.sh"
source "$ROOT/config/settings.sh"
if [ "${EDITION:-padrao}" = "templeos" ]; then
  printf '\033[48;2;255;255;255m\033[38;2;0;0;0m'
  clear
  printf '\033[?25l'
  printf '\033[1;38;2;0;0;170mTempleOS V5.03\033[22;38;2;0;0;0m\n'
  printf '640x480 16 colors\n\n'
  tmodules=(Adam Compiler Kernel BlkDev Mem HolyC DolDoc Graphics Sound Gr Doc Demo Games Apps)
  for mod in "${tmodules[@]}"; do
    printf 'Loading %-12s ... ' "$mod"
    sleep 0.04
    printf '\033[38;2;0;170;0mOK\033[38;2;0;0;0m\n'
  done
  printf '\n\033[1;38;2;204;153;0m>> TempleOS Edition ... OK\033[22;38;2;0;0;0m\n'
  sleep 1
  printf '\033[?25h'
  exit 0
fi

clear
printf '\033[?25l'
modules=(pci acpi nvme eth0 snd_hda usbcore i915 bluetooth cfg80211 ext4 mmu dma irq gpio uart)
for i in $(seq 1 90); do
  mod=${modules[$RANDOM % ${#modules[@]}]}
  printf "${DIM}[%08x]${RESET} ${GREEN}0x%04x${RESET} ${CYAN}%-12s${RESET} init ... ${GREEN}OK${RESET}\n" \
    $((RANDOM * 32768 + RANDOM)) $RANDOM "$mod"
  sleep 0.02
done
printf "\n${MAGENTA}${BOLD}>> mounting /dev/workspace ... OK${RESET}\n"
printf "${MAGENTA}${BOLD}>> injecting neon palette ... OK${RESET}\n"
sleep 0.4
printf '\033[?25h'
