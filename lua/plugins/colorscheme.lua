-- Set the active colorscheme here.
-- The value must be one of the names in a `colorschemes` list below.
local active = "cendre"

-- Each entry is a lazy.nvim spec with two extra keys:
--   colorschemes: the names that the plugin provides
--   setup:        an optional function that runs before `:colorscheme`
local themes = {
  {
    "Aejkatappaja/cendre",
    colorschemes = { "cendre" },
    setup = function()
      require("cendre").setup({
        background = "hard", -- "hard" | "medium" | "soft"
      })
    end,
  },
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    colorschemes = { "kanagawa", "kanagawa-wave", "kanagawa-dragon", "kanagawa-lotus" },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    colorschemes = { "catppuccin", "catppuccin-latte", "catppuccin-frappe", "catppuccin-macchiato", "catppuccin-mocha" },
  },
  {
    "folke/tokyonight.nvim",
    name = "tokyonight",
    colorschemes = { "tokyonight", "tokyonight-night", "tokyonight-storm", "tokyonight-day", "tokyonight-moon" },
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    colorschemes = { "rose-pine", "rose-pine-main", "rose-pine-moon", "rose-pine-dawn" },
  },
  {
    "EdenEast/nightfox.nvim",
    name = "nightfox",
    colorschemes = { "nightfox", "dayfox", "dawnfox", "duskfox", "nordfox", "terafox", "carbonfox" },
  },
}

local found = false

for _, theme in ipairs(themes) do
  local setup = theme.setup
  local is_active = vim.tbl_contains(theme.colorschemes, active)

  -- Remove the extra keys so lazy.nvim only sees a valid spec.
  theme.colorschemes = nil
  theme.setup = nil

  if is_active then
    found = true
    theme.lazy = false
    theme.priority = 1000
    theme.config = function()
      if setup then
        setup()
      end
      vim.cmd.colorscheme(active)
    end
  else
    -- Keep the plugin installed but do not load it at startup.
    theme.lazy = true
  end
end

if not found then
  vim.notify("colorscheme.lua: no theme provides '" .. active .. "'", vim.log.levels.WARN)
end

return themes
