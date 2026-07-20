# Define the preview shell script string
set -gx show_file_or_dir_preview "if test -d {}; eza --tree --color=always {} | head -200; else; bat -n --color=always --line-range :500 {}; end"

# Set default command for fzf
set -gx FZF_DEFAULT_COMMAND 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'

# Reuse default command for Ctrl+T
set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"

# Set options for Ctrl+T and Alt+C previews
set -gx FZF_CTRL_T_OPTS "--preview '$show_file_or_dir_preview'"
set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --color=always {} | head -200'"

# Set up fzf key bindings
fzf --fish | source

bind --erase ctrl-t
bind \cf fzf-file-widget

# comprun
function _fzf_compgen_path
    fd --hidden --exclude .git . "$argv[1]"
end

function _fzf_compgen_dir
    fd --type=d --hidden --exclude .git . "$argv[1]"
end

function fzf_comprun
    # Get the command name (first token on the command line)
    set -l tokens (commandline -co)
    set -l cmd $tokens[1]

    switch $cmd
        case cd
            fzf --preview 'eza --tree --color=always {} | head -200' $argv
        case export unset
            fzf --preview 'eval "echo "$argv[1]""' $argv
        case ssh
            fzf --preview 'dig {}' $argv
        case '*'
            fzf --preview 'bat --style=numbers --color=always {} 2>/dev/null || cat {}' $argv
    end
end

# Replaces current token with fzf selection
function fzf_complete_custom
    set -l selection (fzf_comprun)
    if test -n "$selection"
        commandline -rt "$selection"
    end
    commandline -f repaint
end
bind \cd fzf_complete_custom

# fzf-git
function __fzf_git_sh
    # Get the absolute path to the parent directory of this script (i.e. the
    # parent directory of fzf-git.sh) to use in the key bindings to avoid
    # having to modify `$PATH`.
    set --function fzf_git_sh_path (realpath (status dirname))

    set --function result (SHELL=bash bash "$HOME/.config/fish/conf.d/fzf-git.sh" --run $argv | string join ' ')

    if status is-command-substitution && test -n "$result"
        echo -- $result
    else
        commandline --insert $result
        commandline -f repaint
    end
end

set --local commands branches each_ref files hashes lreflogs remotes stashes tags worktrees

for command in $commands
    set --function key (string sub --length=1 $command)

    eval "bind -M default \cg$key   '__fzf_git_sh $command'"
    eval "bind -M insert  \cg$key   '__fzf_git_sh $command'"
    eval "bind -M default \cg\c$key '__fzf_git_sh $command'"
    eval "bind -M insert  \cg\c$key '__fzf_git_sh $command'"
end
