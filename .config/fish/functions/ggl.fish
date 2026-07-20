function ggl --description 'git pull origin <branch, default current>'
    if test (count $argv) -gt 1
        git pull origin "$argv"
    else
        set -l b
        if test (count $argv) = 0
            set b (git_current_branch)
        else
            set b $argv[1]
        end
        git pull origin $b
    end
end
