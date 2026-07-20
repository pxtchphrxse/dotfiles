function ta --description 'tmux attach -t <session>'
    if test (count $argv) -eq 0
        tmux attach
    else if string match -q -- '-*' $argv[1]
        tmux attach $argv
    else
        tmux attach -t $argv
    end
end
