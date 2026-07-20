# Ported from oh-my-zsh's tmux plugin (zinit snippet OMZP::tmux).
# ta/tad/to/ts/tkss/tds live as functions in ~/.config/fish/functions/.
# Autostart-on-shell-open was disabled in the zsh config (ZSH_TMUX_AUTOSTART=false)
# so it isn't ported here.

alias tksv 'tmux kill-server'
alias tl 'tmux list-sessions'
alias tmuxconf '$EDITOR ~/.tmux.conf'
