# ZINIT
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

source "${ZINIT_HOME}/zinit.zsh"

# zsh Plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab
zinit ice depth=1
zinit light jeffreytse/zsh-vi-mode 

# oh my zsh plugins
zinit snippet OMZP::archlinux
zinit snippet OMZP::command-not-found
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::copypath
zinit snippet OMZP::copyfile

# zsh-completions plugin
autoload -U compinit && compinit
zinit cdreplay -q
# zsh-autosuggestions plugin
bindkey '^ ' autosuggest-accept
# fzf
eval "$(fzf --zsh)"
# zoxide
eval "$(zoxide init --cmd cd zsh)"

# Options
# HISTORY
HISTSIZE=5000
HISTFILE="~/.history"
setopt appendhistory
setopt hist_ignore_space
setopt hist_save_no_dups
setopt hist_ignore_all_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Basic Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)}"
zstyle ':completion:*' menu no

# Aliases, Exports & Variables
alias ls=exa
alias fcdd='fcd ~/C8h11no2/'
alias lst="ls --sort=time"
alias g++d="g++ -o debug_me -g "
alias hello="echo hello $@"
alias get_size="du -d1 -h $1"
alias v=nvim
alias fl="head -n 1 $@"
alias disks="lsblk -oNAME,LABEL,FSTYPE,SIZE"
alias mntwin="sudo mount -t ntfs /dev/nvme0n1p5 /mnt/win10 -ouid=1000,gid=1000,mask=100"
alias glow="glow -p"
alias erc="$EDITOR ~/.zshrc; omz reload"
alias alssrch="alias | fzf | xargs echo "

declare -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[comment]='fg=grey'
alias erc="$EDITOR ~/.zshrc; omz reload"
PATH="/home/$USER/.mysql-shell/bin:$PATH"
alias as="alias | fzf | xargs echo "
alias tmux=tmux\ -u
alias notes=nvim\ $NOTESPATH
export MYNVIMRC=~/.config/nvim/init.lua

# Git ssh key handling
export SSH_AGENT_PID=-1

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
alias pyserver="python -m http.server -d ."
source /usr/share/nvm/init-nvm.sh
export OPENAI_API_KEY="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"

# Functions
function git_discard_ssh_key() {
    kill $SSH_AGENT_PID 
}; alias gdsk=git_discard_ssh_key

function git_load_ssh_key() {
    [[ $# -eq 0 ]] && echo "Give a path to ssh-key." && return
    [[ $# -gt 1 ]] && echo "Only one ssh-key" && return
    eval "$(ssh-agent)"
    ssh-add $1
}; alias glsk=git_load_ssh_key

function fcd () {
    dir=$(find "${1:-.}" -type d 2>/dev/null | fzf) && cd $dir || return
}

function fedit() {
    temp=$(find "${1:-.}" -type f 2>/dev/null | fzf)
    nvim $temp
}
function mirrors_update_info() {
    dir='/etc/pacman.d/'
    file='mirrorlist' 
    last_modified=$(stat $dir$file | grep Modify | cut -d ' ' -f 2-)
    now_sec=$(date +%s)
    then_sec=$(date -d $last_modified +%s)
    seconds_went=$(( now_sec - then_sec ))

    if [[ $seconds_went -lt 60 ]]; then
        echo "Mirrors updated \033[1mnow\033[0m"
    fi

    else if [[ $seconds_went -lt 3600 ]]; then
        echo "Mirrors updated \033[1m$(( seconds_went / 60 )) minute(s) ago\033[0m"
    fi

    else if [[ $seconds_went -lt 86400 ]]; then
        echo "Mirrors updated \033[1m$(( seconds_went / 3600 )) hour(s) & $(( seconds_went % 3600 )) minutes ago\033[0m"
        return
    else
        echo "Mirrors updated \033[1m$(( seconds_went / 86400 )) day(s) & $(( seconds_went % 86400 )) hour(s) ago\033[0m"
        return
    fi
}
