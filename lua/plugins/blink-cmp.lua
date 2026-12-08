return {
  "saghen/blink.cmp",
  dependencies = { 
    "rafamadriz/friendly-snippets",
    "fang2hou/blink-copilot",
  },
  version = "1.*",
  event = { "InsertEnter" },
  opts = {
    keymap = {
      ["<C-p>"] = { "select_prev", "fallback" },
      ["<C-n>"] = { "select_next", "fallback" },
      ["<C-y>"] = { "accept", "fallback" },
      ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<CR>"] = { "fallback" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
    },
    appearance = {
      nerd_font_variant = "mono",
    },
    sources = {
      default = { "copilot", "lsp", "path", "snippets", "buffer" },
      providers = {
        copilot = {
          name = "copilot",
          module = "blink-copilot",
          score_offset = 100,
          async = true,
        },
        -- The built-in providers keep their default settings, except for the score.
        lsp = { score_offset = 90 },
        path = { score_offset = 3 },
        snippets = { score_offset = 80 },
        buffer = { score_offset = -3 },
      },
    },
    -- Show the signature of the function at the cursor.
    signature = {
      enabled = true,
      window = { border = "single" },
    },
    completion = {
      accept = {
        auto_brackets = {
          enabled = true,
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 100,
      },
    },
  },
  opts_extend = { "sources.default" },
}