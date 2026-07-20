function git-svn-dcommit-push --description 'git svn dcommit then push main to svntrunk'
    git svn dcommit
    and git push github (git_main_branch)":svntrunk"
end
