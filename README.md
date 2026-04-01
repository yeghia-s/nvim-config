# nvim-config

Personal Neovim configuration using lazy.nvim.

## Structure

```
~/.config/nvim/
├── init.lua                  # Entry point
└── lua/
    ├── options.lua           # Vim options and settings
    └── plugins/
        ├── init.lua          # Lazy.nvim bootstrap + module imports
        ├── ui.lua            # Catppuccin, lualine, nvim-tree, ibl, render-markdown
        ├── editor.lua        # Gitsigns, autopairs, cmp, telescope, telekasten, todo-comments
        ├── lsp.lua           # Mason + LSP config (clangd, pyright)
        └── treesitter.lua    # Treesitter highlight + indent
```

## Install

```bash
git clone https://github.com/yeghia-s/nvim-config ~/.config/nvim
nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch.
Mason will automatically install clangd and pyright — no manual LSP setup needed.

## Notes (Telekasten)

Telekasten expects the following directory structure under `~/notes`:

```
~/notes/
├── daily/
├── weekly/
├── templates/
│   └── daily.md
└── inbox.md
```

## Dependencies

### Arch
```bash
sudo pacman -S ripgrep fd tree-sitter xclip nodejs npm
```

### Fedora
```bash
sudo dnf install ripgrep fd-find nodejs
npm install -g neovim
```

### Ubuntu/Debian
```bash
sudo apt install ripgrep fd-find nodejs npm xclip
npm install -g neovim
```

A [Nerd Font](https://www.nerdfonts.com/) is required for icons (nvim-web-devicons).
