function gbda --description 'Delete local branches merged into main/develop'
    set -l main (git_main_branch)
    set -l develop (git_develop_branch)
    git branch --no-color --merged | grep -vE "^([+*]|\s*($main|$develop)\s*\$)" | xargs -r git branch --delete 2>/dev/null
end
