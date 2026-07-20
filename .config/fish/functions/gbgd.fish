function gbgd --description 'Delete local branches whose remote is gone'
    env LANG=C git branch --no-color -vv | grep ': gone\]' | cut -c 3- | awk '{print $1}' | xargs git branch -d
end
