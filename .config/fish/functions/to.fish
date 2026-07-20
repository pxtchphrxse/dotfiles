function to --description 'tmux new-session -A -s <name>'
    if test (count $argv) -eq 0
        tmux new-session -A
    else if string match -q -- '-*' $argv[1]
        tmux new-session -A $argv
    else
        tmux new-session -A -s $argv
    end
end
