return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown", "md", "vimwiki" },
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' },
  init = function()
    vim.treesitter.language.register('markdown', 'vimwiki')
  end,
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    file_types = { 'markdown', 'vimwiki' }
  }
}
