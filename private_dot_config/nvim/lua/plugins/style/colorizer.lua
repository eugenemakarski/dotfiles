return {
  "catgoose/nvim-colorizer.lua",
  event = "BufReadPre",
  opts = {
    parsers = {
      names = {
        camelcase = false,
        -- lowercase = false
      },
    },
  },
}
