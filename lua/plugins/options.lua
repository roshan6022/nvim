-- Enable true color support
vim.opt.termguicolors = true

-- Set colorscheme (make sure the theme is installed)
vim.cmd("colorscheme catppuccin-macchiato")

-- Directly use system clipboard for any yank and paste operation
vim.opt.clipboard = "unnamedplus"

-- Setup bufferline (make sure 'akinsho/bufferline.nvim' is installed)
require("bufferline").setup{}
