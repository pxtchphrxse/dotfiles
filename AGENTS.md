# AGENTS.md - Dotfiles Repository

## Overview

This is a **dotfiles repository** containing personal configuration files for development tools. It is NOT a traditional software project with build/test commands. Instead, it contains configuration files that get symlinked to `$HOME`.

## Repository Structure

```
.dotfiles/
├── .config/
│   ├── lazyvim/          # Neovim (LazyVim) configuration
│   ├── kitty/            # Terminal emulator config
│   ├── karabiner/        # Keyboard remapping
│   ├── sketchybar/       # macOS menu bar
│   ├── yabai/            # macOS window manager
│   ├── skhd/             # hotkey daemon
│   ├── fish/             # Fish shell config
│   └── aerospace/        # Window manager config
├── .zshrc                # Zsh configuration
├── .tmux.conf            # Tmux configuration
├── .gitconfig            # Git configuration
└── install.sh            # Setup script
```

## Build/Lint/Test Commands

This repository does NOT have traditional build/lint/test commands. However, the LazyVim configuration includes:

### LazyVim Code Formatting

- **Formatting**: Built-in via `conform.nvim`
- **Linting**: Built-in via `nvim-lint`
- **Lua Formatting**: `stylua` (configured in `.config/lazyvim/stylua.toml`)
  - Indent: 2 spaces
  - Column width: 120

To format Lua files manually:
```bash
stylua --config-path .config/lazyvim/stylua.toml .
```

### Testing Config Changes

Since this is configuration (not code), there are no unit tests. To test changes:

1. Edit configuration files in this repository
2. The dotfiles are symlinked to `$HOME` (see `install.sh`)
3. Restart the relevant application to test changes
4. For Neovim: `:Lazy` to reload, or restart nvim

## Code Style Guidelines

### General Principles

- Configuration files should be well-organized and commented
- Keep each configuration file focused on one tool/concern
- Use symlinks for dotfiles (as done in `install.sh`)

### Lua (LazyVim Plugins)

- Follow LazyVim plugin spec format
- Use 2-space indentation (per stylua.toml)
- 120 character column width
- Use descriptive key names in plugin configs
- Example structure:

```lua
return {
  {
    "owner/repo",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
    config = function() end,
  }
}
```

### Shell Scripts (zsh/fish)

- Use `.zshrc` for zsh, `.config/fish/config.fish` for fish
- Follow existing alias patterns (see `.aliases.zsh`)
- Keep functions focused and documented

### TOML Configuration

- Use standard TOML syntax
- Keep sections logically grouped
- Example (stylua.toml):
  ```toml
  indent_type = "Spaces"
  indent_width = 2
  column_width = 120
  ```

### Git Configuration

- Edit `.gitconfig` for git settings
- Follow existing alias patterns
- Use sensible defaults (editor, ignoreCase, etc.)

### JSON Configuration

- Used in Karabiner Elements
- Follow existing formatting
- Keep complex modifications organized by purpose

## Naming Conventions

- Config files: lowercase with hyphens (e.g., `.tmux.conf`)
- LazyVim plugins: snake_case (e.g., `lsp.lua`, `treesitter.lua`)
- Karabiner: descriptive names for complex modifications
- Shell aliases: short, memorable names matching common tools

## Error Handling

- For shell scripts: use `set -e` for strict mode where appropriate
- For LazyVim: wrap complex setups in `pcall` or use `vim.uv` for async operations
- Always provide fallback values where sensible

## Important Notes

1. **Personal repository**: This is a personal dotfiles repo - modifications should respect the owner's preferences
2. **Platform-specific**: Some configs are macOS-specific (yabai, skhd, karabiner)
3. **Secrets**: Never commit secrets - use `.secret.example.sh` as a template
4. **Custom tools**: Some configs reference custom utilities (e.g., `peco`, `fzf`, `lazygit`)

## Cursor/Copilot Rules

- No existing `.cursor/rules/` or `.cursorrules` found
- No existing `.github/copilot-instructions.md` found
- When editing AI assistant configs, follow the conventions in this file
