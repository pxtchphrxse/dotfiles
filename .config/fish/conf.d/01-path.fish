fish_add_path -g "/opt/homebrew/bin"

set -gx PNPM_HOME "$HOME/Library/pnpm"
fish_add_path -g $PNPM_HOME

fish_add_path -g "$HOME/.antigravity/antigravity/bin"
fish_add_path -g "$HOME/.antigravity-ide/antigravity-ide/bin"
fish_add_path -g "$HOME/.local/bin"
