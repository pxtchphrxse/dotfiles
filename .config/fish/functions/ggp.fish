function ggp --description 'git push origin <branch, default current>'
    if test (count $argv) -gt 1
        git push origin "$argv"
    else
        set -l b
        if test (count $argv) = 0
            set b (git_current_branch)
        else
            set b $argv[1]
        end
        git push origin $b
    end
end
