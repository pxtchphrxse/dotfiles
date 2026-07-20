function tds --description 'Attach to (or create) a tmux session named after this directory'
    set -l dir (basename $PWD)
    set -l md5 (printf '%s' $PWD | md5 -q)
    set -l session_name "$dir-"(string sub -l 6 -- $md5)
    tmux new -As $session_name
end
