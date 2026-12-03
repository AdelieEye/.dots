# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls -lah --color=always --group-directories-first'
alias rm=' rm -I --preserve-root'
alias cp='cp -i'
alias mv='mv -i'

# PS1='| \t \w ?$? \\$ '
# PS1='| \[\e[38;5;234;48;5;136m\]\t\[\e[0m\] \[\e[38;5;143m\]\w\[\e[0m\] ?\[\e[38;5;244m\]$?\[\e[0m\] \\$ '
PS1='| \[\e[38;5;246;48;5;235m\]\t\[\e[0m\] \[\e[38;5;143m\]\w\[\e[0m\] ?\[\e[38;5;244m\]$?\[\e[0m\] \\$ '
export PATH="$HOME/.local/bin:$PATH"

if [ -z "$XDG_RUNTIME_DIR" ]; then
    export XDG_RUNTIME_DIR="/tmp/$(id -u)-runtime-dir"
    mkdir -pm 0700 "$XDG_RUNTIME_DIR"
fi

if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec startx
fi
