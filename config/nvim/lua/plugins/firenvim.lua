-- nvim inside browser text fields. Re-run `:call firenvim#install(0)` after nvim updates,
-- since the installed launcher points at nvim's current path.
return {
  "glacambre/firenvim",
  lazy = not vim.g.started_by_firenvim,
  build = ":call firenvim#install(0)",
  init = function()
    -- Only open when triggered with the extension's shortcut, not on every text field
    vim.g.firenvim_config = {
      localSettings = { [".*"] = { takeover = "never" } },
    }
  end,
}
