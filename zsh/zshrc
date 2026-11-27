# ZINIT
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

source "${ZINIT_HOME}/zinit.zsh"

setopt APPEND_HISTORY
setopt EXTENDED_HISTORY
setopt SHARE_HISTORY
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

# zsh Plugins
zinit light zsh-users/zsh-syntax-highlighting
# zinit light zdharma-continuum/fast-syntax-highlighting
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
autoload -U compinit 
compinit
zinit cdreplay -q
# zsh-autosuggestions plugin
# fzf
eval "$(fzf --zsh)"
# zoxide
eval "$(zoxide init --cmd cd zsh)"
# oh-my-posh
# eval "$(oh-my-posh init zsh)"
# starship prompt enable
[[ $STARSHIP_SESSION_KEY ]] || eval "$(starship init zsh)"

# Aliases, Exports & Variables
export KEYTIMEOUT=1
export MANPAGER=moor
export PAGER=moor
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT=$ANDROID_HOME
export ANDROID_USER_HOME="$HOME/.android"
export NOTESPATH="$HOME/C8h11no2/notes"
export VIZPATH="$HOME/C8h11no2/vizes"
alias bm="figlet $1"
alias finit="deno run -A -r https://fresh.deno.dev"
alias ls='exa --icons=auto'
alias l='ls -l'
alias vbstart='VBoxManage startvm "$VM_NAME" --type headless'
alias fcdd='fcd ~/C8h11no2/'
alias lst="ls --sort=time"
alias g++d="g++ -o debug_me -g "
alias hello="echo hello $@"
alias get_size="du -d1 -h $1"
alias v=nvim
alias ggpush="git push origin HEAD"
alias fl="head -n 1 $@"
alias disks="lsblk -oNAME,LABEL,FSTYPE,SIZE,FSUSED"
alias mntwin="sudo mount -t ntfs /dev/nvme0n1p5 /mnt/win10 -ouid=1000,gid=1000,mask=100"
alias glow="glow -p"
alias erc="nvim ~/.zshrc"
declare -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[comment]='fg=grey'
PATH="$HOME/.deno/bin:$HOME/.mysql-shell/bin:$PATH"
alias as="alias | fzf | xargs echo "
alias tmux=tmux\ -u
export EDITOR=nvim
export VIZPATH
alias notes=$EDITOR\ $NOTESPATH
alias viz=$EDITOR\ $VIZPATH
export MYNVIMRC=~/.config/nvim/init.lua
export STARSHIP_CONFIG=~/.config/starship/config.toml
alias pkg="sudo pacman"
alias pkgy="sudo pacman --noconfirm"
alias pkgI="sudo pacman --noconfirm -S"
alias pkgS="sudo pacman --noconfirm -Ss"
export GIT_PAGER=moor


# Git ssh key handling
export SSH_AGENT_PID=-1

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
alias pyserver="python -m http.server -d ."
# source /usr/share/nvm/init-nvm.sh
alias n=npm

# ZVM options
export ZVM_KEYTIMEOUT=0


# Functions
# Load environment variables from a .env file

loadenv() {
  local env_file="${1:-.env}"

  if [ -f "$env_file" ]; then
    # 1. Filter out comments (#) and empty lines
    # 2. Export each line
    export $(grep -v '^#' "$env_file" | xargs)
    echo "✅ Loaded environment variables from: $env_file"
  else
    echo "❌ Error: File '$env_file' not found."
    return 1
  fi
}

function manpy() {
    python3 -c "help($1)"
}

function mwatch() {
    iters=0;
    while true;
    do
        echo $iters
        clear
        $0
        iters+=1
        sleep 1
    done
}

function open_editor() {
  if [[ -n "$EDITOR" ]]; then
    "$EDITOR"
  else
    echo "EDITOR environment variable not set."
  fi
}
zvm_define_widget open_editor open_editor
zvm_bindkey vicmd '^e' open_editor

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

function _mirrors_update_info() {
	dir='/etc/pacman.d/'
	file='mirrorlist' 
	last_modified=$(stat $dir$file | grep Modify | cut -d ' ' -f 2-)
	now_sec=$(date +%s)
	then_sec=$(date -d $last_modified +%s)
	seconds_went=$(( now_sec - then_sec ))

	if [[ $seconds_went -lt 60 ]]; then
		echo "Mirrors updated \033[1mnow\033[0m"
		return
	fi

	if [[ $seconds_went -lt 3600 ]]; then
		echo "Mirrors updated \033[1m$(( seconds_went / 60 )) minute(s) ago\033[0m"
		return
	fi

	if [[ $seconds_went -lt 86400 ]]; then
		echo "Mirrors updated \033[1m$(( seconds_went / 3600 )) hour(s) & $(( (seconds_went % 3600) / 60 )) minutes ago\033[0m"
		return
	else
		echo "Mirrors updated \033[1m$(( seconds_went / 86400 )) day(s) & $(( seconds_went % 86400 / 86400 )) hour(s) ago\033[0m"
		return
	fi
	return
}; alias mirrorUpdateStatus=_mirrors_update_info; alias mus=_mirrors_update_info

# WARN: Don't use this function Starship gets recursively
# initialized, see line 36 then starship starts to show
# some function recursion limit error
function _reload_config {
	echo Reloading .zshrc
	source ~/.zshrc
	echo Reloaded .zshrc
}; alias _rc=_reload_config

function _show_mirrors {
	$MANPAGER /etc/pacman.d/mirrorlist
	$MANPAGER /etc/pacman.d/chaotic-mirrorlist
};alias sm=_show_mirrors;

function _mount_arnold {
    echo "Mounting Jurassic Park's directory"
    sudo mount -t cifs //jurassicpark/home/arnold ~/Jurassic Park/arnold/ -o username=arnold,uid=$UID,gid=$GID
    echo "Mounted"
}

# Completions
# eval "$(ng completion script)"
# eval "$(gh completion -s zsh)"
# eval "$(oh-my-posh completion zsh)"
eval "$(deno completions zsh)"


# source ~/.sensetive

# pnpm
export PNPM_HOME="/home/ian/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end


# NC -> Nerd Character
# NCf -> Nerd Character Flipped
# NC2 -> Secondary Nerd Character

# Circular bar
# export NC=
# export NCf=
# export NC2=|
# export NC2f=|
# export NC2=
# export NC2f=

# Powerline bar
# export NC=
# export NCf=
# export NC2=
# export NC2f=

# Slant bar
export NC=
export NCf=
export NC2=
export NC2f=

# Clean Look
# export NC=' '
# export NCf=' '
export NC2=
export NC2f=

