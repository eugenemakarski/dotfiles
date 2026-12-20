return {
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
      "hrsh7th/cmp-nvim-lsp",
    },
    -- Installed servers are enabled automatically
    opts = {
      ensure_installed = {
        "bashls",
        "basedpyright",
        "cssls",
        "docker_compose_language_service",
        "dockerls",
        "gopls",
        "html",
        "jsonls",
        "lua_ls",
        "marksman",
        "ruby_lsp",
        "taplo",
        "vtsls",
        "yamlls",
      },
    },
    config = function(_, opts)
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      require("mason-lspconfig").setup(opts)

      -- Installed outside Mason (by Nix on NixOS); only enable where present
      for _, server in ipairs({ "clangd", "nixd" }) do
        if vim.fn.executable(server) == 1 then
          vim.lsp.enable(server)
        end
      end

      -- Neovim already maps K, grn, gra, grr, gri, gO; add the rest on attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
          end
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
        end,
      })
    end,
  },

  -- Formatters and linters that aren't language servers
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = { "prettier", "ruff", "shfmt", "stylua" },
    },
  },

  -- Neovim API completion and types when editing this config
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
}
