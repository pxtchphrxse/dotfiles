function gk --description 'Open gitk for all branches'
    command gitk --all --branches $argv &
    disown
end
