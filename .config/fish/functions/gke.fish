function gke --description 'Open gitk for all reflog entries'
    command gitk --all (git log --walk-reflogs --pretty=%h) &
    disown
end
