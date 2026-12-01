if status is-interactive
    # Commands to run in interactive sessions can go here
end


# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# claude-code-sync commands
fish_add_path ~/claude-code-sync

# pnpm
set -gx PNPM_HOME "/Users/pxtchphrxse/Library/pnpm"
if not string match -q -- "$PNPM_HOME/bin" $PATH
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/pxtchphrxse/google-cloud-sdk/path.fish.inc' ]; . '/Users/pxtchphrxse/google-cloud-sdk/path.fish.inc'; end
