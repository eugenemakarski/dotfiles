return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cond = not vim.g.started_by_firenvim, -- no statusline in a browser text box
    event = "VeryLazy",
    opts = {
      options = {
        theme = "auto",
        globalstatus = true,
      },
    },
  },

  -- Shows [2/7] next to search matches; n/N/*/# re-trigger it
  {
    "kevinhwang91/nvim-hlslens",
    event = "VeryLazy",
    config = function()
      require("hlslens").setup()

      local map = function(lhs, rhs)
        vim.keymap.set("n", lhs, rhs .. "<Cmd>lua require('hlslens').start()<CR>")
      end
      map("n", "<Cmd>execute('normal! ' . v:count1 . 'n')<CR>")
      map("N", "<Cmd>execute('normal! ' . v:count1 . 'N')<CR>")
      map("*", "*")
      map("#", "#")
      map("g*", "g*")
      map("g#", "g#")
    end,
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
      },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = "markdown",
    opts = {},
  },
}
