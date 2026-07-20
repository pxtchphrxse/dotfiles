function gpristine --description 'Hard reset and remove all untracked/ignored files'
    git reset --hard
    and git clean --force -dfx
end
