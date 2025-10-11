-- =========================
-- Keymaps
-- =========================

local opts = { noremap = true, silent = true }

-- Leader key
vim.g.mapleader = " "  -- Space as leader

-- -------------------------
-- Telescope
-- -------------------------
vim.keymap.set("n", "<leader>fs", "<cmd>Telescope find_files<CR>", { desc = "Find Files" })
vim.keymap.set("n", "<leader>fp", "<cmd>Telescope git_files<CR>", { desc = "Git Files" })
vim.keymap.set("n", "<leader>fz", "<cmd>Telescope live_grep<CR>", { desc = "Live Grep" })
vim.keymap.set("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "Recent Files" })

-- -------------------------
-- NvimTree
-- -------------------------
vim.keymap.set("n", "<leader>e", ":NvimTreeFindFileToggle<CR>", { desc = "Toggle File Explorer" })
vim.keymap.set("n", "<leader>ee", ":NvimTreeFocus<CR>", { desc = "Focus File Explorer" })

-- -------------------------
-- Markdown Preview
-- -------------------------
vim.keymap.set("n", "<leader>mp", ":MarkdownPreviewToggle<CR>", { desc = "Toggle Markdown Preview" })

-- -------------------------
-- Commenting
-- -------------------------
vim.keymap.set({"n", "v"}, "<leader>/", ":CommentToggle<CR>", { desc = "Toggle Comment" })

-- -------------------------
-- LSP Format
-- -------------------------
vim.keymap.set("n", "<leader>fmd", vim.lsp.buf.format, { desc = "Format Document" })

-- -------------------------
-- Bottom Terminal
-- -------------------------
vim.keymap.set('n', '<leader>t', ':belowright 15split | terminal<CR>', opts)

-- -------------------------
-- Window Navigation (Normal + Terminal)
-- -------------------------
-- Normal mode navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Terminal mode navigation (works directly in terminal)
vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], opts)
vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], opts)
vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], opts)
vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], opts)
vim.keymap.set('t', '<C-w>', [[<C-\><C-n><C-w>]], opts) -- for normal Ctrl-w commands