function tkss --description 'tmux kill-session -t <name>'
    if test (count $argv) -eq 0
        tmux kill-session
    else if string match -q -- '-*' $argv[1]
        tmux kill-session $argv
    else
        tmux kill-session -t $argv
    end
end
