function gtl --description 'List tags matching a prefix'
    git tag --sort=-v:refname -n --list "$argv[1]*"
end
