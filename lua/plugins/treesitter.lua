-- =============================================================================
-- Treesitter
-- =============================================================================
return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = "VeryLazy",
    config = function()
      vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/site")
      require("nvim-treesitter").setup {
        highlight = { enable = true },
        indent    = { enable = true },
      }
    end,
  },
}
