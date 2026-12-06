# Interactive Bash settings. Login shells load this through ~/.bash_profile.
[[ $- == *i* ]] || return

# Environment -----------------------------------------------------------------
# Add paths only once, even when this file is sourced again with `refresh`.
_path_add() {
    case ":$PATH:" in
        *":$1:"*) return ;;
    esac

    if [[ ${2:-prepend} == append ]]; then
        export PATH="${PATH:+$PATH:}$1"
    else
        export PATH="$1${PATH:+:$PATH}"
    fi
}

_path_add /opt/homebrew/bin
_path_add /Library/PostgreSQL/16/bin append


if JAVA_HOME=$(/usr/libexec/java_home -v17 2>/dev/null); then
    export JAVA_HOME
    _path_add "$JAVA_HOME/bin"
fi
unset -f _path_add

# Shell options and history ----------------------------------------------------
shopt -s autocd histappend
HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=erasedups:ignoreboth
HISTTIMEFORMAT='%F %T '
# Share history between open shells at each prompt.
PROMPT_COMMAND='history -a; history -c; history -r'

# Command aliases -------------------------------------------------------------
alias clear='/usr/bin/clear'
alias c='/usr/bin/clear'
alias q='exit'
alias h='history'
alias p='cat'
alias cs='clear; ls'
alias l='ls -lah --color=auto'

# Directory shortcuts ---------------------------------------------------------
alias home='cd ~'
alias dev='cd ~/Code'
alias code='cd ~/Code'
alias repos='cd ~/Repos'
alias notebook='cd ~/Code/Notebook'
alias obs='cd ~/Obsidian/My\ Vault'
alias root='cd /'
alias dtop='cd ~/Desktop'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Config shortcuts ------------------------------------------------------------
alias refresh='source ~/.bashrc'
alias bashrc='vim ~/.bashrc'

# Prompt: Gruvbox colors -------------------------------------------------------
PS1='\[\e[38;5;214m\]\u\[\e[0m\]@\[\e[38;5;142m\]\h\[\e[0m\] \[\e[38;5;109m\]\w\[\e[0m\]\[\e[38;5;214m\]\$\[\e[0m\] '
