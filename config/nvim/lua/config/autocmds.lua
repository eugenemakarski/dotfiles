local autocmd = vim.api.nvim_create_autocmd
local group = vim.api.nvim_create_augroup("user", { clear = true })

autocmd("TextYankPost", {
  group = group,
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})

autocmd("VimResized", {
  group = group,
  desc = "Keep splits equal when the terminal resizes",
  command = "tabdo wincmd =",
})
