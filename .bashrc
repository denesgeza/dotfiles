# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Syntax highlighting for Bash (ble.sh)
[[ $- == *i* ]] && source /usr/share/blesh/ble.sh

# ble.sh evaluates only the first entry of an array-valued PROMPT_COMMAND.
if declare -F ble-attach >/dev/null && [[ $(declare -p PROMPT_COMMAND 2>/dev/null) == "declare -a "* ]]; then
        printf -v _prompt_commands '%s\n' "${PROMPT_COMMAND[@]}"
        unset PROMPT_COMMAND
        PROMPT_COMMAND=$_prompt_commands
        unset _prompt_commands
fi

# Make an alias for invoking commands you use constantly
alias n="nvim"
alias lg="lazygit"

# Yazi
function y() {
        local tmp cwd
        tmp="$(mktemp -t yazi-cwd.XXXXXX)" || return
        yazi "$@" --cwd-file="$tmp"
        if cwd="$(cat -- "$tmp")" && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
                cd -- "$cwd"
        fi
        rm -f -- "$tmp"
}

alias bsh='nvim ~/.bashrc'
alias bs='source ~/.bashrc'

# File locations
alias dot="cd $HOME/Projects/dotfiles"

# Python virtual environment management
alias web="cd $HOME/Projects/website-django/"
alias act="source .venv/bin/activate"
alias rs="source .venv/bin/activate && python manage.py runserver"
alias mm="python manage.py makemigrations"
alias mp="python manage.py migrate"
alias nr="npm run"

alias uvo="uv tree --outdated"
alias uvp="uv pip list --outdated"

# some more ls aliases
alias l='eza -al --icons'
alias ll='ls -alF'
alias la='ls -a'
alias l='ls -CF'
alias ..='cd ..'
alias x="exit"
. "$HOME/.cargo/env"
