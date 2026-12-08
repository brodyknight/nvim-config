return {
  {
    "folke/lazydev.nvim",
    ft = "lua", -- Load only for Lua files.
    opts = {
      library = {
        -- Load the luvit types when the word `vim.uv` is found.
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta", lazy = true },
}
