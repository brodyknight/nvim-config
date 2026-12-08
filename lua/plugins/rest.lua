-- The treesitter parser for `http` is in the install list in treesitter.lua.
return {
  "rest-nvim/rest.nvim",
  ft = { "http" },
  dependencies = { "nvim-treesitter/nvim-treesitter" },
}
