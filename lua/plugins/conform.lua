return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff" },
      markdown = { "prettierd" },
      xml = { "xmlformatter" },
      c = { "clang-format" },
      yaml = { "prettierd" },
      sql = { "pg_format" },
      toml = { "taplo" },
    },
  },
}
