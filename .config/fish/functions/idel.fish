function idel --description 'Split tmux pane horizontally then vertically, both in cwd'
    t split-pane -h -c .
    and t split-pane -c .
end
