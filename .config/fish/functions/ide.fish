function ide --description 'New tmux window with a split pane, both in cwd'
    t new-window -c .
    and t split-pane -c .
end
