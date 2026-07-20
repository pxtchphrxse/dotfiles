# Keybindings: Ctrl+P and Ctrl+N search history based on what you've typed so far
function fish_user_key_bindings
    bind \cp history-search-backward
    bind \cn history-search-forward
end

# Set history size to 10,000 commands
set -gx FISH_HISTSIZE 10000
