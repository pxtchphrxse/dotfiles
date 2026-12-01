# iOS / CocoaPods toolchain (M-Drive app)
# Homebrew's `cocoapods` formula is broken against Homebrew ruby 4.x (missing ffi
# for the vendored ethon gem). CocoaPods is installed instead under keg-only
# ruby@3.1 in a dedicated GEM_HOME, and put ahead of /opt/homebrew/bin on PATH.
set -gx GEM_HOME $HOME/.gem/ruby-3.1
fish_add_path -g $GEM_HOME/bin
