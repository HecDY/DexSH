# Prompt neon do DexSH, carregado só no shell central
[ -f "$HOME/.bashrc" ] && source "$HOME/.bashrc"
export DEXSH=1

__dexsh_prompt() {
    local status=$?
    local mag=$'\e[38;2;255;0;200m'
    local cyan=$'\e[38;2;0;229;255m'
    local green=$'\e[38;2;0;255;136m'
    local yellow=$'\e[38;2;255;220;0m'
    local red=$'\e[38;2;255;45;85m'
    local dim=$'\e[38;2;110;110;140m'
    local reset=$'\e[0m'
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

printf '\e[38;2;255;0;200m[ DEXSH SHELL ]\e[0m \e[38;2;110;110;140m// prompt neon ativo\e[0m\n'
