local map = vim.keymap.set

-- maintain selection when indenting
map("v", ">", ">gv", { desc = "Indent right and reselect" })
map("v", "<", "<gv", { desc = "Indent left and reselect" })

-- buffers
map("n", "<leader>bd", ":bd<CR>", { silent = true, desc = "Close current buffer" })

-- Conform.nvim
map("n", "<leader>fm", function()
  require("conform").format({ lsp_format = "fallback" })
end, { desc = "general format file" })

-- telescope.nvim
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "telescope live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "telescope find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "telescope help page" })
map("n", "<leader>ma", "<cmd>Telescope marks<CR>", { desc = "telescope find marks" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "telescope find oldfiles" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "telescope find in current buffer" })
map("n", "<leader>gc", "<cmd>Telescope git_commits<CR>", { desc = "telescope git commits" })
map("n", "<leader>gt", "<cmd>Telescope git_status<CR>", { desc = "telescope git status" })
map("n", "<leader>pt", "<cmd>Telescope terms<CR>", { desc = "telescope pick hidden term" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "telescope find files" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "telescope find keymaps" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "telescope document symbols" })
map("n", "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", { desc = "telescope workspace symbols" })

-- toggle-checkbox.nvim
map("n", "<leader>tt", ":lua require('toggle-checkbox').toggle()<CR>", { silent = true, desc = "Toggle markdown checkbox" })

-- toggleterm.nvim
map("n", "<leader>\\", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })

-- window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- window navigation from a terminal window
map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], { desc = "Go to left window" })
map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], { desc = "Go to lower window" })
map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], { desc = "Go to upper window" })
map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], { desc = "Go to right window" })
