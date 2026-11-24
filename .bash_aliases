set -o ignoreeof # immortal tmux

# Env
export PATH="$PATH:/opt/nvim/"
export PATH="${PATH}:/opt/gcc-14/bin" # Helios tools
export LIBVIRT_DEFAULT_URI=qemu:///system
export SDE=/opt/oxide/tofino_sde


# Navigation
alias tconf="cd ~/dev/dotfiles && nvim ."
alias tvim="cd ~/.config/nvim"
alias tdev="cd ~/dev"
alias tclu="cd ~/dev/clu"
alias tden="cd ~/dev/dendrite"
alias tden2="cd ~/dev/worktree/dendrite2"

# Shortcuts
alias v="nvim ."
alias caffeinate='systemd-inhibit --what="sleep:shutdown:idle:handle-lid-switch" --who="caffeinate" --why="Staying busy" sleep infinity'

# Git aliases
function gc() {
    git commit -m "$1"
}

function git() {
    [[ -t 2 ]] && banner "Use JJ" >&2
    command git "$@"
}

alias gp="git push origin"
alias gpforce="git push origin --force-with-lease"

function gg() {
    git add . && gc "$1" && gp
}

