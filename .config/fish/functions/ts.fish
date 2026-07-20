function ts --description 'tmux new-session -s <name>'
    if test (count $argv) -eq 0
        tmux new-session
    else if string match -q -- '-*' $argv[1]
        tmux new-session $argv
    else
        tmux new-session -s $argv
    end
end
