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
            -- lazydev.nvim supplies the Neovim runtime types and the `vim` global.
            workspace = {
              checkThirdParty = false,
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })
      vim.lsp.config("terraformls", {
        -- Use a shell so that the redirect suppresses stderr.
        cmd = { "sh", "-c", "exec terraform-ls serve 2>/dev/null" },
      })
      vim.lsp.config("pyright", {
        root_markers = { "pyproject.toml", "setup.py", ".git" },
      })

      require("mason-lspconfig").setup({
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
