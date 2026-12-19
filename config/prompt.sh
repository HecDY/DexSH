# Prompt do DexSH, carregado só no shell central, cores do tema
[ -f "$HOME/.bashrc" ] && source "$HOME/.bashrc"
DEXSH_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DEXSH_ROOT/config/settings.sh"
source "$DEXSH_ROOT/config/palette.sh"
export DEXSH=1

__dexsh_prompt() {
    local status=$?
    local mag="$(printf '%b' "$MAGENTA")"
    local cyan="$(printf '%b' "$CYAN")"
    local green="$(printf '%b' "$GREEN")"
    local yellow="$(printf '%b' "$YELLOW")"
    local red="$(printf '%b' "$RED")"
    local dim="$(printf '%b' "$DIM")"
    local reset="$(printf '%b' "$RESET")"
    local cwd="${PWD/#$HOME/\~}"
    local gitseg=""
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        local branch dirty
        branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        dirty=$(git status --porcelain 2>/dev/null | wc -l)
        dirty=${dirty//[[:space:]]/}
        gitseg="─\[${yellow}\][${branch} *${dirty}]\[${reset}\]"
    fi
    local arrow=$green
    local statusseg=""
    if [ "$status" -ne 0 ]; then
        arrow=$red
        statusseg="\[${red}\][${status}]\[${reset}\] "
    fi
    PS1="\[${dim}\]┌─\[${reset}\]\[${mag}\][\u@\h]\[${reset}\]─\[${cyan}\][${cwd}]\[${reset}\]${gitseg}\n\[${dim}\]└─\[${reset}\]${statusseg}\[${arrow}\]❯\[${reset}\] "
}

if [[ -z "${PROMPT_COMMAND:-}" ]]; then
    PROMPT_COMMAND=__dexsh_prompt
elif [[ "$PROMPT_COMMAND" != *"__dexsh_prompt"* ]]; then
    PROMPT_COMMAND="__dexsh_prompt; $PROMPT_COMMAND"
fi

printf "${MAGENTA}[ DEXSH SHELL ]${RESET} ${DIM}// prompt ${THEME} ativo${RESET}\n"
