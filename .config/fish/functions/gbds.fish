function gbds --description 'Delete local branches whose commits are all upstream'
    set -l default_branch (git_main_branch)
    if test $status -ne 0
        set default_branch (git_develop_branch)
    end

    git for-each-ref refs/heads/ --format='%(refname:short)' | while read -l branch
        set -l merge_base (git merge-base $default_branch $branch)
        set -l tree (git rev-parse $branch^{tree})
        set -l commit_tree (git commit-tree $tree -p $merge_base -m _)
        if string match -q -- '-*' (git cherry $default_branch $commit_tree)
            git branch -D $branch
        end
    end
end
