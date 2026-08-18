-- =============================================================================
-- Editor Plugins
-- =============================================================================
return {
  -- Git signs in gutter
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require('gitsigns').setup {
        signs = {
          add          = { text = "+" },
          change       = { text = "~" },
          delete       = { text = "_" },
          topdelete    = { text = "‾" },
          changedelete = { text = "~" },
        },
      }
    end,
  },

  -- Auto pairs
  {
    "windwp/nvim-autopairs",
    config = function()
      require('nvim-autopairs').setup()
    end,
  },

  -- Completion
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local cmp = require('cmp')
      cmp.setup {
        mapping = cmp.mapping.preset.insert {
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>']      = cmp.mapping.confirm { select = true },
          ['<Tab>']     = cmp.mapping.select_next_item(),
          ['<S-Tab>']   = cmp.mapping.select_prev_item(),
        },
        sources = {
          { name = "nvim_lsp" },
        },
      }
    end,
  },

  -- Fuzzy finder
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files)
      vim.keymap.set('n', '<leader>fg', builtin.live_grep)
      vim.keymap.set('n', '<leader>fb', builtin.buffers)
    end,
  },

  -- Plenary (utility lib, required by telescope/telekasten)
  "nvim-lua/plenary.nvim",

  -- Zettelkasten notes
  {
    "renerocksai/telekasten.nvim",
    dependencies = { "nvim-telescope/telescope.nvim", "mattn/calendar-vim" },
    config = function()
      require('telekasten').setup {
        home      = vim.fn.expand("~/notes"),
        dailies   = vim.fn.expand("~/notes/daily"),
        weeklies  = vim.fn.expand("~/notes/weekly"),
        templates = vim.fn.expand("~/notes/templates"),
        template_new_daily = vim.fn.expand("~/notes/templates/daily.md"),
      }

      vim.keymap.set("n", "<leader>zf", "<cmd>Telekasten find_notes<cr>",    { desc = "Find notes" })
      vim.keymap.set("n", "<leader>zg", "<cmd>Telekasten search_notes<cr>",  { desc = "Search notes" })
      vim.keymap.set("n", "<leader>zn", "<cmd>Telekasten new_note<cr>",      { desc = "New note" })
      vim.keymap.set("n", "<leader>zd", "<cmd>Telekasten goto_today<cr>",    { desc = "Daily note" })
      vim.keymap.set("n", "<leader>zc", "<cmd>Telekasten show_calendar<cr>", { desc = "Calendar" })
      vim.keymap.set("n", "<leader>zz", "<cmd>Telekasten follow_link<cr>",   { desc = "Follow link" })
      vim.keymap.set("n", "<leader>zb", "<cmd>Telekasten show_backlinks<cr>", { desc = "Backlinks" })
      vim.keymap.set("n", "<leader>zt", "<cmd>Telekasten show_tags<cr>",     { desc = "Tags" })
      vim.keymap.set("n", "<leader>zp", "<cmd>Telekasten panel<cr>",         { desc = "Panel" })
      vim.keymap.set("n", "<leader>zi", ":e ~/notes/inbox.md<cr>",           { desc = "Inbox" })
    end,
  },

  -- Todo comments (highlights TODO/FIXME/NOTE etc.)
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require('todo-comments').setup()
      vim.keymap.set('n', '<leader>zo', '<cmd>TodoTelescope<cr>', { desc = "Todo list" })
    end,
  },
}
