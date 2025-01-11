if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
# alias vim='echo USE nvim'
alias orld="omz reload"
alias lst="ls --sort=time"
alias g++d="g++ -o debugME -g "
alias get_size="du -d1 -h $1"
alias v=nvim
alias disks="lsblk -oNAME,LABEL,FSTYPE,SIZE"
alias mntwin="sudo mount -t ntfs /dev/nvme0n1p5 /mnt/win10 -ouid=1000,gid=1000,mask=100"
alias glow="glow -p"
alias erc="$EDITOR ~/.zshrc; omz reload"
alias alssrch="alias | fzf | xargs echo "

export PAGER=moar
