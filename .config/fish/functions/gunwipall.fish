function gunwipall --description 'Undo all consecutive WIP commits'
    set -l _commit (git log --grep='--wip--' --invert-grep --max-count=1 --format=format:%H)
    if test "$_commit" != (git rev-parse HEAD)
        git reset $_commit; or return 1
    end
end
