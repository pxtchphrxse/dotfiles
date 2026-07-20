# Ported from ~/.aliases.zsh. Loaded last so it can override the plugin
# aliases above (gcm/gcam), matching the zsh file's explicit unalias+realias.

alias yg 'yarn generate'
alias ymi 'yarn migrate'
alias vim nvim
alias v vim
alias dc docker-compose
alias dcg "docker-compose -f $HOME/docker-compose.yaml"
alias vdcg "vim $HOME/docker-compose.yaml"
alias ls 'eza -g --icons auto'
alias la 'eza -a -g --icons auto'
alias ll 'eza -l -g --icons auto'
alias ld 'eza -D -g --icons auto'
alias lda 'eza -a -D -g --icons auto'
alias lla 'll -a'
alias lld 'll -D'
alias llda 'lla -D'
alias tree 'ls --tree'
alias t tmux
alias tls 't ls'
alias tkw 't killw'
alias gcm 'g commit -m'
alias gcam 'g commit --amend -m'
alias gh 'g hist'
alias gpl 'g pl'
alias lg lazygit
alias sv 'fd | fzf | xargs nvim'
alias yz yazi
