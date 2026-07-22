return {
  "windwp/nvim-ts-autotag",
  event = "InsertEnter",
  opts = {
    per_filetype = {
      ["eruby"] = {
        enable_close = false,
        enable_rename = false,
        enable_close_on_slash = false,
      },
    },
  },
}
