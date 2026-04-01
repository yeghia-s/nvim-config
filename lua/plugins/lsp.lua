-- =============================================================================
-- LSP
-- =============================================================================

-- Shared on_attach keymap helper
local function on_attach(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set('n', 'gd',         vim.lsp.buf.definition,  opts)
  vim.keymap.set('n', 'K',          vim.lsp.buf.hover,        opts)
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename,       opts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action,  opts)
  vim.keymap.set('n', '[d',         vim.diagnostic.goto_prev, opts)
  vim.keymap.set('n', ']d',         vim.diagnostic.goto_next, opts)
end

return {
  -- Mason: automatic LSP server installer
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require('mason').setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require('mason-lspconfig').setup {
        ensure_installed = { "clangd", "pyright" },
        automatic_installation = true,
      }
    end,
  },

  -- LSP configs
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.config('clangd', { on_attach = on_attach })
      vim.lsp.enable('clangd')

      vim.lsp.config('pyright', { on_attach = on_attach })
      vim.lsp.enable('pyright')
    end,
  },
}
