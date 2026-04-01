-- =============================================================================
-- Options
-- =============================================================================
vim.g.mapleader = " "

vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.tabstop        = 4
vim.opt.shiftwidth     = 4
vim.opt.expandtab      = true
vim.opt.smartindent    = true
vim.opt.wrap           = true
vim.opt.ignorecase     = true
vim.opt.smartcase      = true
vim.opt.termguicolors  = true
vim.opt.scrolloff      = 8
vim.opt.signcolumn     = "yes"
vim.opt.updatetime     = 50
vim.opt.clipboard      = "unnamedplus"
vim.opt.rtp:append(vim.fn.stdpath("data") .. "/site")
