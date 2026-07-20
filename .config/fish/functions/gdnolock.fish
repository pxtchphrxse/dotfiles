function gdnolock --description 'git diff excluding lockfiles'
    git diff $argv ':(exclude)package-lock.json' ':(exclude)*.lock'
end
