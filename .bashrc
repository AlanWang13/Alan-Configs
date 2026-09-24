#Gruv box inspired ps1
PS1="\[\e[38;5;214m\]\u\[\e[0m\]@\[\e[38;5;142m\]\h\[\e[0m\] \[\e[38;5;109m\]\w\[\e[0m\]\[\e[38;5;214m\]\$\[\e[0m\] "

#alias
alias q="exit"
alias c="clear"
alias h="history"
alias p="cat"
alias cs="clear;ls"
alias l="ls -lah --color=auto"

alias ..='cd ..'

#Autocd
shopt -s autocd
#Bash History
HISTSIZE=100000
HISTFILESIZE=200000
