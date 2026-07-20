function tad --description 'tmux attach -d -t <session>'
    if test (count $argv) -eq 0
        tmux attach -d
    else if string match -q -- '-*' $argv[1]
        tmux attach -d $argv
    else
        tmux attach -d -t $argv
    end
end
