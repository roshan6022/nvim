-- Enable true color support
vim.opt.termguicolors = true

-- Set colorscheme (make sure the theme is installed)
vim.cmd("colorscheme catppuccin-macchiato")

-- Setup bufferline (make sure 'akinsho/bufferline.nvim' is installed)
require("bufferline").setup{}
