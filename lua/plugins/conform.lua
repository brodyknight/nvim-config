return {
  "stevearc/conform.nvim",
  -- The <leader>fm mapping in config/mapping.lua loads this plugin on first use.
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_fix", "ruff_format" },
      markdown = { "prettierd" },
      xml = { "xmlformatter" },
      c = { "clang-format" },
      yaml = { "prettierd" },
      sql = { "pg_format" },
      toml = { "taplo" },
      sh = { "shfmt" },
      bash = { "shfmt" },
    },
  },
}
