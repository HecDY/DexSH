#!/usr/bin/env bash
sudo apt update
sudo apt install -y tmux figlet lolcat bat git tty-clock iproute2 iputils-ping
sudo apt install -y fastfetch || echo "fastfetch nao esta no repo, segue sem ele (opcional)"
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.local/bin"
ln -sf "$ROOT/bible" "$HOME/.local/bin/bible"
ln -sf "$ROOT/bible" "$HOME/.local/bin/Bible"
ln -sf "$ROOT/oracle" "$HOME/.local/bin/oracle"
ln -sf "$ROOT/oracle" "$HOME/.local/bin/Oracle"
echo "comandos bible e oracle instalados em ~/.local/bin"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "aviso: ~/.local/bin nao esta no seu PATH, adicione para usar o comando bible" ;;
esac
