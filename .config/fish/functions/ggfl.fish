function ggfl --description 'git push --force-with-lease origin <branch, default current>'
    set -l b
    if test (count $argv) = 1
        set b $argv[1]
    else
        set b (git_current_branch)
    end
    git push --force-with-lease origin $b
end
