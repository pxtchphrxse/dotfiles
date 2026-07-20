function ideh --description 'Split tmux pane vertically then horizontally, both in cwd'
    t split-pane -c .
    and t split-pane -h -c .
end
