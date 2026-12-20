#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
source "$ROOT/lib/utils.sh"
CODE_DIR="$ROOT/fake-repos"
CODE_PATH_PREFIX="~/Documentos"
CODE_BRANCHES=(main dev feature/neon-ui hotfix/irq experiment/mm)
if [ "${EDITION:-padrao}" = "templeos" ]; then
  CODE_DIR="$ROOT/editions/templeos/code"
  CODE_PATH_PREFIX="Demo"
  CODE_BRANCHES=(main dev feat/vga feat/sprites hotfix/boot)
fi
last=""
while true; do
  mapfile -t code_files < <(find "$CODE_DIR" -type f \
    \( -name '*.c' -o -name '*.h' -o -name '*.asm' -o -name '*.s' -o -name '*.sh' -o -name '*.HC' -o -name '*.DD' \) \
    2>/dev/null)
  file=""
  if [ "${#code_files[@]}" -gt 0 ]; then
    file="${code_files[$RANDOM % ${#code_files[@]}]}"
  fi
  if [ -z "$file" ]; then
    clear
    title "CODE STREAM"
    printf "${RED}%s vazio${RESET}\n" "${CODE_DIR#$ROOT/}"
    sleep 5
    continue
  fi
  if [ "$file" = "$last" ] && [ "${#code_files[@]}" -gt 1 ]; then continue; fi
  last="$file"
  rel="${file#$CODE_DIR/}"
  repo="${rel%%/*}"
  branches=("${CODE_BRANCHES[@]}")
  branch="${branches[$RANDOM % ${#branches[@]}]}"
  hash="$(printf '%04x%03x' "$RANDOM" $((RANDOM % 4096)))"
  clear
  title "CODE STREAM"
  printf "${GREEN}${BOLD}%s${RESET} ${CYAN}branch:%s${RESET} ${YELLOW}@%s${RESET}\n" "$repo" "$branch" "$hash"
  printf "${DIM}%s/%s${RESET}\n\n" "$CODE_PATH_PREFIX" "$rel"
  BAT_LANG=()
  case "$file" in *.HC|*.DD) BAT_LANG=(--language=c) ;; esac
  if [ "${EDITION:-padrao}" = "templeos" ]; then
    python3 "$ROOT/editions/templeos/holyc-color.py" "$file"
  elif command -v batcat >/dev/null; then
    batcat --style=numbers --color=always --paging=never --theme=ansi "${BAT_LANG[@]}" "$file"
  elif command -v bat >/dev/null; then
    bat --style=numbers --color=always --paging=never --theme=ansi "${BAT_LANG[@]}" "$file"
  else
    cat -n "$file"
  fi | head -n 80 | while IFS= read -r line; do
    printf '%s\n' "$line"
    sleep 0.06
  done
  sleep 3
done
