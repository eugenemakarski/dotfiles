return {
  -- Jump anywhere with labels (does what hop does, plus treesitter selection)
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "o" }, -- visual S is nvim-surround's
        function()
          require("flash").treesitter()
        end,
        desc = "Flash treesitter",
      },
    },
  },

  -- ys{motion}{char} add, ds{char} delete, cs{old}{new} change, S{char} in visual mode
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },

  -- Match each file's existing indentation (tabs/spaces, width)
  {
    "tpope/vim-sleuth",
    lazy = false, -- tiny; must be loaded before the first file opens
  },

  -- Symbol outline sidebar; { and } jump between symbols in attached buffers
  {
    "stevearc/aerial.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    event = { "BufReadPost", "BufNewFile" },
    keys = {
      { "<leader>co", "<cmd>AerialToggle!<CR>", desc = "Outline" },
    },
    opts = {
      on_attach = function(buf)
        vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = buf, desc = "Previous symbol" })
        vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = buf, desc = "Next symbol" })
      end,
    },
  },

  -- Edit directories like a buffer; `-` opens the parent directory
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false, -- so `nvim .` opens oil
    keys = {
      { "-", "<cmd>Oil<CR>", desc = "Parent directory" },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
        end
        map("]h", function()
          gs.nav_hunk("next")
        end, "Next hunk")
        map("[h", function()
          gs.nav_hunk("prev")
        end, "Previous hunk")
        map("<leader>gp", gs.preview_hunk, "Preview hunk")
        map("<leader>gr", gs.reset_hunk, "Reset hunk")
        map("<leader>gb", gs.blame_line, "Blame line")
      end,
    },
  },
}
