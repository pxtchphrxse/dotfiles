function gccd --description 'git clone --recurse-submodules and cd into it'
    set -l repo $argv[-1]
    command git clone --recurse-submodules $argv; or return
    if test -d "$repo"
        cd $repo
    else
        cd (basename $repo .git)
    end
end
