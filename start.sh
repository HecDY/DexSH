#!/usr/bin/env bash
cd "$(dirname "$0")"
ROOT="$PWD"
source config/settings.sh
source config/palette.sh
if [ "${EDITION:-padrao}" = "templeos" ]; then
  source "$ROOT/editions/templeos/labels.sh"
fi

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
# Tema nas bordas e na status bar
"${TMUX_CMD[@]}" set-option -g status-style "bg=${HEX_BG:-black},fg=$HEX_CYAN"
"${TMUX_CMD[@]}" set-option -g status-left "#[fg=${STATUS_LEFT_COLOR:-$HEX_MAGENTA},bold]${STATUS_LEFT:- DexSH }"
"${TMUX_CMD[@]}" set-option -g status-left-length 30
"${TMUX_CMD[@]}" set-option -g status-right "#[fg=$HEX_GREEN]%H:%M:%S #[fg=$HEX_CYAN]%d/%m/%Y "
"${TMUX_CMD[@]}" set-option -g pane-border-format " #[fg=$HEX_CYAN]#{pane_title} "
"${TMUX_CMD[@]}" set-option -g pane-border-style "fg=$TMUX_BORDER"
"${TMUX_CMD[@]}" set-option -g pane-active-border-style "fg=$TMUX_ACTIVE_BORDER,bold"
"${TMUX_CMD[@]}" set-option -g window-style "bg=${HEX_BG:-black},fg=${HEX_FG:-default}"
"${TMUX_CMD[@]}" set-option -g window-active-style "bg=${HEX_BG:-black},fg=${HEX_FG:-default}"
# Atalhos F1-F5 e Alt+1-5 pros paineis
"${TMUX_CMD[@]}" bind-key -n F1 select-pane -t "$left"
"${TMUX_CMD[@]}" bind-key -n F2 select-pane -t "$gitpane"
"${TMUX_CMD[@]}" bind-key -n F3 select-pane -t "$center"
"${TMUX_CMD[@]}" bind-key -n F4 select-pane -t "$code"
"${TMUX_CMD[@]}" bind-key -n F5 select-pane -t "$clock"
"${TMUX_CMD[@]}" bind-key -n F7 display-popup -E -s "bg=#FFFFFF,fg=#000000" -S "fg=#0000AA" -w 80% -h 90% "$ROOT/bible"
"${TMUX_CMD[@]}" bind-key -n M-7 display-popup -E -s "bg=#FFFFFF,fg=#000000" -S "fg=#0000AA" -w 80% -h 90% "$ROOT/bible"
"${TMUX_CMD[@]}" bind-key -n F8 display-popup -E -s "bg=#FFFFFF,fg=#000000" -S "fg=#0000AA" -w 60% -h 40% "$ROOT/oracle --wait"
"${TMUX_CMD[@]}" bind-key -n M-8 display-popup -E -s "bg=#FFFFFF,fg=#000000" -S "fg=#0000AA" -w 60% -h 40% "$ROOT/oracle --wait"
"${TMUX_CMD[@]}" bind-key -n M-1 select-pane -t "$left"
"${TMUX_CMD[@]}" bind-key -n M-2 select-pane -t "$gitpane"
"${TMUX_CMD[@]}" bind-key -n M-3 select-pane -t "$center"
"${TMUX_CMD[@]}" bind-key -n M-4 select-pane -t "$code"
"${TMUX_CMD[@]}" bind-key -n M-5 select-pane -t "$clock"
"${TMUX_CMD[@]}" select-pane -t "$clock" -T "CLOCK"
"${TMUX_CMD[@]}" select-pane -t "$center"

exec "${TMUX_CMD[@]}" attach-session -t "$SESSION"
