return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- markdown / markdown_inline are bundled with nvim 0.10+, no need to install.
    require("nvim-treesitter").install({
      "lua", "terraform", "hcl", "go", "c", "http",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
