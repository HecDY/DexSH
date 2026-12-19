#!/usr/bin/env bash
cd "$(dirname "$0")"
ROOT="$PWD"
source config/settings.sh
source config/palette.sh

if [ -n "$TMUX" ]; then
  echo "sai do tmux atual primeiro (Ctrl+b, depois d)"
  exit 1
fi
command -v tmux >/dev/null || { echo "roda ./install.sh primeiro"; exit 1; }

./boot/kernel-dump.sh
./boot/intro.sh

TMUX_CMD=(tmux -L dexsh -f "$ROOT/config/tmux.conf")
"${TMUX_CMD[@]}" kill-session -t "$SESSION" 2>/dev/null || true

header=$("${TMUX_CMD[@]}" new-session -d -s "$SESSION" -x "$(tput cols)" -y "$(tput lines)" -P -F "#{pane_id}" -c "$ROOT" "./widgets/header.sh")
left=$("${TMUX_CMD[@]}" split-window -t "$header" -v -l 86% -P -F "#{pane_id}" -c "$ROOT" "./widgets/system.sh")
center=$("${TMUX_CMD[@]}" split-window -t "$left" -h -l 74% -P -F "#{pane_id}" -c "$HOME" "bash --rcfile '$ROOT/config/prompt.sh' -i")
code=$("${TMUX_CMD[@]}" split-window -t "$center" -h -l 46% -P -F "#{pane_id}" -c "$ROOT" "./widgets/code-stream.sh")
clock=$("${TMUX_CMD[@]}" split-window -t "$code" -v -l 45% -P -F "#{pane_id}" -c "$ROOT" "./widgets/clock.sh")
gitpane=$("${TMUX_CMD[@]}" split-window -t "$left" -v -l 46% -P -F "#{pane_id}" -c "$ROOT" "./widgets/git-panel.sh")

"${TMUX_CMD[@]}" select-pane -t "$header" -T "HEADER"
"${TMUX_CMD[@]}" select-pane -t "$left" -T "SYSTEM"
"${TMUX_CMD[@]}" select-pane -t "$gitpane" -T "GIT"
"${TMUX_CMD[@]}" select-pane -t "$center" -T "SHELL"
"${TMUX_CMD[@]}" select-pane -t "$code" -T "CODE"
"${TMUX_CMD[@]}" select-pane -t "$clock" -T "CLOCK"
"${TMUX_CMD[@]}" select-pane -t "$center"

exec "${TMUX_CMD[@]}" attach-session -t "$SESSION"
