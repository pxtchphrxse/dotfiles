function gbg --description 'List local branches whose remote is gone'
    env LANG=C git branch -vv | grep ': gone\]'
end
