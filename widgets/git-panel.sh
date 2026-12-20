#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/config/settings.sh"
source "$ROOT/config/palette.sh"
source "$ROOT/lib/utils.sh"
MAX_GIT_REPOS="${MAX_GIT_REPOS:-13}"
FAKE_GIT="${FAKE_GIT:-1}"
FAKE_GIT_FILE="$ROOT/config/fake-git.txt"
if [ "${EDITION:-padrao}" = "templeos" ] && [ -f "$ROOT/editions/templeos/fake-git.txt" ]; then
  FAKE_GIT_FILE="$ROOT/editions/templeos/fake-git.txt"
fi
REAL_GIT=1
if [ "${EDITION:-padrao}" = "templeos" ]; then
  REAL_GIT=0
fi
GIT_SCROLL_DELAY="${GIT_SCROLL_DELAY:-0.45}"
lines=()
offset=0

add_repo() {
  local l1 l2
  printf -v l1 "${GREEN}%-22s${RESET} ${CYAN}%-12s${RESET} ${YELLOW}*%s${RESET}" "$1" "$2" "$3"
  printf -v l2 "${DIM}  %s${RESET}" "$4"
  lines+=("$l1" "$l2")
}

collect() {
  lines=()
  local count=0
    if [ "$REAL_GIT" = 1 ]; then
    while read -r gitdir; do
      local repo name branch dirty last
      repo="$(dirname "$gitdir")"
      name="$(basename "$repo")"
      branch="$(git -C "$repo" branch --show-current 2>/dev/null)"
      dirty="$(git -C "$repo" status --porcelain 2>/dev/null | wc -l)"
      last="$(git -C "$repo" log -1 --pretty=format:'%h %s' 2>/dev/null | cut -c1-40)"
      add_repo "$name" "$branch" "$dirty" "$last"
      count=$((count + 1))
    done < <(find "$REPOS_DIR" -maxdepth 4 -name .git -type d 2>/dev/null | head -n "$MAX_GIT_REPOS")
    fi
  if [ "$FAKE_GIT" = 1 ] && [ "$count" -lt "$MAX_GIT_REPOS" ] && [ -f "$FAKE_GIT_FILE" ]; then
    local needed=$((MAX_GIT_REPOS - count))
    while IFS='|' read -r name branch dirty hash msg; do
      add_repo "$name" "$branch" "$dirty" "$hash $msg"
    done < <(grep -Ev '^(#|$)' "$FAKE_GIT_FILE" | head -n "$needed")
  fi
  if [ "${#lines[@]}" = 0 ]; then
    local msg
    printf -v msg "${RED}nenhum repo em %s${RESET}" "$REPOS_DIR"
    lines+=("$msg")
  fi
  lines+=("")
}

render_frame() {
  local rows view total pos i idx
  rows="$(tput lines)"
  view=$((rows - 3))
  [ "$view" -lt 5 ] && view=5
  total="${#lines[@]}"
  pos=$(( (offset % total + total) % total ))
  printf '\033[H'
  printf "${MAGENTA}${BOLD}[ GIT // %s ]${RESET}\033[K\n" "$GITHUB_USER"
  printf "${CYAN}----------------------------------------${RESET}\033[K\n"
  for ((i = 0; i < view; i++)); do
    idx=$(( (i + pos) % total ))
    printf '%s\033[K\n' "${lines[idx]}"
  done
  printf '\033[J'
}

trap 'printf "\033[?25h"; exit' INT TERM
printf '\033[?25l'
clear
while true; do
  collect
  rows="$(tput lines)"
  if [ "${#lines[@]}" -le $((rows - 3)) ]; then
    offset=0
    render_frame
    sleep "$REFRESH_GIT"
  else
    end=$((SECONDS + REFRESH_GIT))
    while [ "$SECONDS" -lt "$end" ]; do
      render_frame
      offset=$((offset - 1))
      sleep "$GIT_SCROLL_DELAY"
    done
  fi
done
