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
        ├── dap.lua           # Mason-nvim-dap + debugging (codelldb for C/C++, debugpy for Python)
        └── treesitter.lua    # Treesitter highlight + indent
```

## Install

```
git clone https://github.com/yeghia-s/nvim-config ~/.config/nvim
nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch.
Mason will automatically install clangd, pyright, codelldb, and debugpy — no manual LSP or debugger setup needed.

## Keymaps

### LSP

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `K` | Hover docs |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

### Debugging (DAP)

C/C++ (via codelldb) and Python (via debugpy) are supported.

| Key | Action |
|---|---|
| `<F5>` | Continue / start debugging |
| `<F10>` | Step over |
| `<F11>` | Step into |
| `<F12>` | Step out |
| `<leader>b` | Toggle breakpoint |
| `<leader>B` | Conditional breakpoint |
| `<leader>dr` | Open REPL |

The dap-ui panel (variables, stack, breakpoints, REPL) opens automatically when a debug session starts and closes when it ends.

### Fuzzy finding (Telescope)

| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Open buffers |

### Notes (Telekasten)

| Key | Action |
|---|---|
| `<leader>zf` | Find notes |
| `<leader>zg` | Search notes |
| `<leader>zn` | New note |
| `<leader>zd` | Today's daily note |
| `<leader>zz` | Follow link under cursor |
| `<leader>zb` | Show backlinks |
| `<leader>zt` | Show tags |
| `<leader>zp` | Open panel |
| `<leader>zi` | Open inbox.md |
| `<leader>zo` | Todo list (Telescope-powered) |

### File tree

| Key | Action |
|---|---|
| `<leader>e` | Toggle nvim-tree |

### Completion (insert mode)

| Key | Action |
|---|---|
| `<C-Space>` | Trigger completion |
| `<CR>` | Confirm selection |
| `<Tab>` | Next item |
| `<S-Tab>` | Previous item |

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

```
sudo pacman -S ripgrep fd tree-sitter xclip nodejs npm
```

### Fedora

```
sudo dnf install ripgrep fd-find nodejs
npm install -g neovim
```

### Ubuntu/Debian

```
sudo apt install ripgrep fd-find nodejs npm xclip
npm install -g neovim
```

A [Nerd Font](https://www.nerdfonts.com/) is required for icons (nvim-web-devicons).

For C/C++ debugging, ensure your project builds with debug symbols (e.g. `-DCMAKE_BUILD_TYPE=Debug` for CMake) — codelldb needs them to map source to running state.
