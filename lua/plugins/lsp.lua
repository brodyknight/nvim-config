return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup({
        suggestion = { enabled = false },
        panel = { enabled = false },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "j-hui/fidget.nvim",
      "saghen/blink.cmp",
    },

    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      require("fidget").setup({})
      require("mason").setup()

      -- mason-lspconfig v2 enables each installed server with vim.lsp.enable().
      -- Set server options with vim.lsp.config() before that happens.
      vim.lsp.config("*", {
        capabilities = capabilities,
      })
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" }, -- Recognise 'vim' global
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })
      vim.lsp.config("terraformls", {
        cmd = { "terraform-ls", "serve", "2>/dev/null" }, -- Suppress stderr
      })
      vim.lsp.config("pyright", {
        root_markers = { "pyproject.toml", "setup.py", ".git" },
      })

      require("mason-lspconfig").setup({
        automatic_installation = true,
        ensure_installed = {
          "lua_ls",
          "rust_analyzer",
          "gopls",
          "ts_ls",
          "docker_compose_language_service",
          "dockerls",
          "html",
          "cssls",
          "marksman",
          "pyright",
          "terraformls",
          "tflint",
          "svelte",
          "ansiblels",
          "jsonls",
          "powershell_es",
          "lemminx",
          "clangd",
          "gitlab_ci_ls",
          "postgres_lsp",
          "templ"
        },
      })

      vim.diagnostic.config({
        -- update_in_insert = true,
        virtual_text = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = true,
          header = "",
          prefix = "",
        },
      })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      ensure_installed = {
        "shellcheck",
        "shfmt",
        "ansible-lint",
        "xmlformatter",
        "prettierd",
        "clang-format",
        "pgformatter",
        "taplo",
      }
    }
  },
}
