function gwipe --description 'Hard reset and remove all untracked files'
    git reset --hard
    and git clean --force -df
end
