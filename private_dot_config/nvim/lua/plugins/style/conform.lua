return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      ruby = { "rubocop" },
      eruby = { "erb_format" },
      go = { "gofumpt", "goimports" },
      sh = { "shfmt" },
      markdown = { "prettier" },
    },
    formatters = {
      rubocop = {
        command = "bundle",
        args = {
          "exec",
          "rubocop",
          "--no-server",
          "--auto-correct-all",
          "--stderr",
          "--format",
          "quiet",
          "--stdin",
          "$FILENAME",
        },
        exit_codes = { 0, 1, 2 },
      },
    },
  },
}
