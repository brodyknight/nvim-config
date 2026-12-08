return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    -- Use the native fzf sorter. Ignore the error if the build is not available.
    pcall(telescope.load_extension, "fzf")
  end,
}
