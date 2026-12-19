#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
source "$ROOT/lib/utils.sh"
last=""
while true; do
  file="$(find "$ROOT/fake-repos" -type f \
    \( -name '*.c' -o -name '*.h' -o -name '*.asm' -o -name '*.s' -o -name '*.sh' \) \
    2>/dev/null | shuf -n 1)"
  if [ -z "$file" ]; then
    clear
    title "CODE STREAM"
    printf "${RED}fake-repos/ vazia${RESET}\n"
    sleep 5
    continue
  fi
  [ "$file" = "$last" ] && continue
  last="$file"
  rel="${file#$ROOT/fake-repos/}"
  repo="${rel%%/*}"
  branches=(main dev feature/neon-ui hotfix/irq experiment/mm)
  branch="${branches[$RANDOM % ${#branches[@]}]}"
  hash="$(printf '%04x%03x' "$RANDOM" $((RANDOM % 4096)))"
  clear
  title "CODE STREAM"
  printf "${GREEN}${BOLD}%s${RESET} ${CYAN}branch:%s${RESET} ${YELLOW}@%s${RESET}\n" "$repo" "$branch" "$hash"
  printf "${DIM}~/Documentos/%s${RESET}\n\n" "$rel"
  if command -v batcat >/dev/null; then
    batcat --style=numbers --color=always --paging=never --theme=ansi "$file"
  elif command -v bat >/dev/null; then
    bat --style=numbers --color=always --paging=never --theme=ansi "$file"
  else
    cat -n "$file"
  fi | head -n 80 | while IFS= read -r line; do
    printf '%s\n' "$line"
    sleep 0.06
  done
  sleep 3
done
