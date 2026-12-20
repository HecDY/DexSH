# Edicao TempleOS: desvia pra paleta da edicao
_dexsh_config_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_dexsh_root="$(cd "$_dexsh_config_dir/.." && pwd)"
if [ -z "${EDITION:-}" ] && [ -z "${THEME:-}" ] && [ -f "$_dexsh_config_dir/settings.sh" ]; then
    source "$_dexsh_config_dir/settings.sh"
fi
if [ "${EDITION:-padrao}" = "templeos" ]; then
    source "$_dexsh_root/editions/templeos/palette.sh"
    unset _dexsh_config_dir _dexsh_root
    return 0 2>/dev/null || exit 0
fi
unset _dexsh_config_dir _dexsh_root

# Paleta do DexSH: os nomes sao papeis, os valores mudam com o tema
RESET='\033[0m'
BOLD='\033[1m'
DIM='\033[2m'

if [ -z "${THEME:-}" ]; then
    _dexsh_palette_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    [ -f "$_dexsh_palette_dir/settings.sh" ] && source "$_dexsh_palette_dir/settings.sh"
    unset _dexsh_palette_dir
fi

case "${THEME:-neon}" in
    matrix)
        CYAN='\033[38;2;0;255;65m'
        MAGENTA='\033[38;2;0;200;80m'
        GREEN='\033[38;2;120;255;140m'
        RED='\033[38;2;255;60;60m'
        YELLOW='\033[38;2;180;255;0m'
        HEX_CYAN="#00ff41"
        HEX_MAGENTA="#00c850"
        HEX_GREEN="#78ff8c"
        HEX_RED="#ff3c3c"
        HEX_YELLOW="#b4ff00"
        TMUX_BORDER="colour46"
        TMUX_ACTIVE_BORDER="colour82"
        THEME_CLOCK=2
        ;;
    amber)
        CYAN='\033[38;2;255;176;0m'
        MAGENTA='\033[38;2;255;120;0m'
        GREEN='\033[38;2;255;205;90m'
        RED='\033[38;2;255;60;0m'
        YELLOW='\033[38;2;255;225;130m'
        HEX_CYAN="#ffb000"
        HEX_MAGENTA="#ff7800"
        HEX_GREEN="#ffcd5a"
        HEX_RED="#ff3c00"
        HEX_YELLOW="#ffe182"
        TMUX_BORDER="colour214"
        TMUX_ACTIVE_BORDER="colour208"
        THEME_CLOCK=3
        ;;
    crimson)
        CYAN='\033[38;2;255;120;150m'
        MAGENTA='\033[38;2;255;0;60m'
        GREEN='\033[38;2;255;185;195m'
        RED='\033[38;2;255;0;80m'
        YELLOW='\033[38;2;255;170;0m'
        HEX_CYAN="#ff7896"
        HEX_MAGENTA="#ff003c"
        HEX_GREEN="#ffb9c3"
        HEX_RED="#ff0050"
        HEX_YELLOW="#ffaa00"
        TMUX_BORDER="colour211"
        TMUX_ACTIVE_BORDER="colour197"
        THEME_CLOCK=1
        ;;
    *)
        THEME=neon
        CYAN='\033[38;2;0;255;255m'
        MAGENTA='\033[38;2;255;0;255m'
        GREEN='\033[38;2;0;255;120m'
        RED='\033[38;2;255;40;80m'
        YELLOW='\033[38;2;255;220;0m'
        HEX_CYAN="#00ffff"
        HEX_MAGENTA="#ff00ff"
        HEX_GREEN="#00ff78"
        HEX_RED="#ff2850"
        HEX_YELLOW="#ffdc00"
        TMUX_BORDER="colour51"
        TMUX_ACTIVE_BORDER="colour201"
        THEME_CLOCK=7
        ;;
esac
