-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)


-- Setup lazy.nvim
require("lazy").setup({

-- Dashboard Plugin
  require("plugins.dashboard"),

-- Lazy nvim theme Catppuccin
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },

-- Telescope 
{
	'nvim-telescope/telescope.nvim', tag = '0.1.8',
	dependencies = { 'nvim-lua/plenary.nvim' }
},

-- File tree
{
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  requires = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      filters = {
        dotfiles = false,     -- show files starting with .
      },
      git = {
        ignore = false,       -- show files ignored by .gitignore (like .env)
      },
    })
  end,
},

-- Comment Code
{
  "terrortylor/nvim-comment",
  config = function()
    require("nvim_comment").setup({
      create_mappings = false,
    })
  end,
},

-- Visualize buffers as tabs
{
  'akinsho/bufferline.nvim',
  version = "*",
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require("bufferline").setup{}
  end,
},

-- Preview markdown live in web browser
-- Doesn't work yet
-- {
--   "iamcco/markdown-preview.nvim",
--   ft = { "markdown" },
--   build = function()
--     vim.fn["mkdp#util#install"]()
--   end,
-- },

-- Alternative Solution
-- {
--   "iamcco/markdown-preview.nvim",
--   ft = { "markdown" },
--   build = "cd app && yarn install",  -- or: "cd app && npm install"
--   config = function()
--     vim.g.mkdp_auto_start = 0
--     vim.g.mkdp_auto_close = 1
--   end,
-- },

-- LSP zero
  {
    'VonHeikemen/lsp-zero.nvim',
    branch = 'v3.x',
    lazy = true,
    config = false,
    init = function()
      -- Disable automatic setup, we are doing it manually
      vim.g.lsp_zero_extend_cmp = 0
      vim.g.lsp_zero_extend_lspconfig = 0
    end,
  },
  {
    'williamboman/mason.nvim',
    lazy = false,
    config = true,
  },

  -- Autocompletion
  {
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    dependencies = {
      {'L3MON4D3/LuaSnip'},
    },
    config = function()
      -- Here is where you configure the autocompletion settings.
      local lsp_zero = require('lsp-zero')
      lsp_zero.extend_cmp()

      -- And you can configure cmp even more, if you want to.
      local cmp = require('cmp')
      local cmp_action = lsp_zero.cmp_action()

      cmp.setup({
        formatting = lsp_zero.cmp_format({details = true}),
         mapping = cmp.mapping.preset.insert({
        ['<C-Space>'] = cmp.mapping.complete(),               -- trigger completion manually
        ['<CR>'] = cmp.mapping.confirm({ select = true }),    -- accept suggestion
        ['<C-u>'] = cmp.mapping.scroll_docs(-4),             -- scroll docs up
        ['<C-d>'] = cmp.mapping.scroll_docs(4),              -- scroll docs down
        ['<C-f>'] = cmp_action.luasnip_jump_forward(),       -- snippet jump forward
        ['<C-b>'] = cmp_action.luasnip_jump_backward(),      -- snippet jump backward
    }),
      })
    end
  },

  -- LSP
  {
    'neovim/nvim-lspconfig',
    cmd = { 'LspInfo', 'LspInstall', 'LspStart' },
    event = { "BufReadPre", "BufNewFile" },
    ft = { "lua", "javascript", "typescript", "typescriptreact", "javascriptreact" }, -- if you want LSP only for these
    dependencies = {
      { 'hrsh7th/cmp-nvim-lsp' },
     { 'williamboman/mason-lspconfig.nvim' },
    },
  config = function()
    local lsp_zero = require('lsp-zero')
    lsp_zero.extend_lspconfig()

    lsp_zero.on_attach(function(client, bufnr)
      lsp_zero.default_keymaps({ buffer = bufnr })
    end)

    require('mason-lspconfig').setup({
      ensure_installed = {
        -- only install language servers you want
        "typescript-language-server",  -- JavaScript/TypeScript
    
      },
      handlers = {
        lsp_zero.default_setup,
        lua_ls = function()
          local lua_opts = lsp_zero.nvim_lua_ls()
          require('lspconfig').lua_ls.setup(lua_opts)
        end,
      }
    })
  end,
},

})
