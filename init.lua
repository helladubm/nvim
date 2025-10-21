-- 🧛 Dracula / JetBrains inspired Neovim config --

-- Plugin manager: Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Dracula theme
  { "Mofiqul/dracula.nvim" },
  -- Better syntax highlighting
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  -- File explorer
  { "nvim-tree/nvim-tree.lua" },
  -- Statusline
  { "nvim-lualine/lualine.nvim" },
  -- 🔍 Fuzzy finder
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
  -- 🧱 Indentation guides
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  -- 🧠 Autocompletion engine
  { "hrsh7th/nvim-cmp" },
  -- Completion sources
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "hrsh7th/cmp-cmdline" },
  -- LSP support 🔧
  { "neovim/nvim-lspconfig" },
})

-- 🦇 UI and Colors
vim.cmd.colorscheme("dracula")
vim.opt.termguicolors = true

-- 🧭 General settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.cursorline = true

-- 🧰 Plugins setup
require('lualine').setup {
  options = { theme = 'dracula' }
}
require('nvim-tree').setup()

-- 🖱️ Keybindings
vim.keymap.set('n', '<C-n>', ':NvimTreeToggle<CR>', { noremap = true, silent = true })

