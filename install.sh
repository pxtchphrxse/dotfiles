#!/bin/zsh

# Install xCode cli tools
echo "Installing commandline tools..."
xcode-select --install

# Install Brew
echo "Installing Brew..."
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew analytics off

# Brew Taps
echo "Installing Brew Formulae..."
brew tap homebrew/cask-fonts
brew tap daipeihust/tap
brew tap felixkratz/formulae

# Brew Formulae
brew install zsh-autosuggestions
brew install zsh-syntax-highlighting
brew install tree
brew install neovim
brew install wget
brew install jq
brew install ripgrep
brew install rename
brew install neofetch
brew install sketchybar
brew install svim
brew install lazygit
brew install fzf
brew install wrk
brew install tmux
brew install im-select
brew install nowplaying-cli # now playing metadata for the sketchybar HUD
brew install yabai
brew install skhd

# Brew Casks
echo "Installing Brew Casks..."
brew install --cask item2
brew install --cask ngrok
brew install --cask sf-symbols
brew install --cask fig
brew install --cask karabiner-elements
brew install --cask alacritty
brew install --cask kitty

# Mac App Store Apps
echo "Installing Mac App Store Apps..."
mas install 1480933944 #Vimari

# Config Files
echo "Linking Config Files"
ln -s ./.config/nvim $HOME/.config/nvim
ln -s ./.config/svim $HOME/.config/svim
ln -s ./.config/sketchybar $HOME/.config/sketchybar
ln -s ./.config/sketchybar-hud $HOME/.config/sketchybar-hud
ln -s ./.config/yabai $HOME/.config/yabai
ln -s ./.config/skhd $HOME/.config/skhd
ln -s ./.config/alacritty $HOME/.config/alacritty
ln -s ./.config/kitty $HOME/.config/kitty

# The sketchybar HUD island runs as a second sketchybar instance. sketchybar
# takes both its mach service name and its config directory from argv[0], so it
# needs a differently named symlink to the same binary; it then reads
# ~/.config/sketchybar-hud/sketchybarrc. Started from the main sketchybarrc.
echo "Linking sketchybar HUD instance"
ln -s "$(which sketchybar)" "$(dirname "$(which sketchybar)")/sketchybar-hud"

# Start Services
echo "Starting Services (grant permissions)..."
brew services start svim
brew services start sketchybar
brew services start yabai
brew services start skhd
