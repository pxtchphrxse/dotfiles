function ggu --description 'git pull --rebase origin <branch, default current>'
    set -l b
    if test (count $argv) = 1
        set b $argv[1]
    else
        set b (git_current_branch)
    end
    git pull --rebase origin $b
end
