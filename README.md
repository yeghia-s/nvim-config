# nvim-config

Personal Neovim configuration using lazy.nvim.

## Structure

```
~/.config/nvim/
├── init.lua              # Entry point
└── lua/
    ├── options.lua       # Vim options and settings
    └── plugins/
        ├── init.lua      # Lazy.nvim bootstrap
        ├── ui.lua        # Colorscheme, statusline, file tree
        ├── editor.lua    # Git, autopairs, telescope, completion
        ├── lsp.lua       # Mason + LSP config (clangd, pyright)
        └── treesitter.lua
```

## Install

```bash
git clone https://github.com/yeghia-s/nvim-config ~/.config/nvim
nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch.
Mason will automatically install clangd and pyright.

## Dependencies

### Linux

- `ripgrep` for Telescope live grep: `sudo pacman -S ripgrep`
- `tree-sitter`: `sudo pacman -S tree-sitter`
- `xclip`: `sudo pacman -S xclip`
- `nodejs/npm`: `sudo pacman -S nodejs npm`
- A [Nerd Font](https://www.nerdfonts.com/) for icons

### FreeBSD
 - Install `llvm` via pkg for `clangd`
 - Remove `clangd` from Mason's `ensure_installed`
 - `ripgrep, nodejs, npm, tree-sitter, xclip` via pkg
