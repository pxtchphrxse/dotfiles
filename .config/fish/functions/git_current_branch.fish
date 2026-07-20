function git_current_branch --description 'Print current git branch (or short SHA if detached)'
    set -l ref (command git symbolic-ref --quiet HEAD 2>/dev/null)
    if test $status -ne 0
        set ref (command git rev-parse --short HEAD 2>/dev/null); or return
    end
    echo (string replace -r '^refs/heads/' '' -- $ref)
end
