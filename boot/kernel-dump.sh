#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/palette.sh"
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
