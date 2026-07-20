function work_in_progress --description 'Warn if HEAD is a WIP commit'
    git -c log.showSignature=false log -n 1 2>/dev/null | grep -q -- "--wip--"; and echo "WIP!!"
end
