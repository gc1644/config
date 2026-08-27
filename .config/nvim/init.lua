-- base

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.o.number = true
vim.o.relativenumber = true
vim.o.clipboard = "unnamedplus"
vim.o.termguicolors = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"

-- plugins

vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", build = "make" },
})

-- theme 

require("catppuccin").setup({
  flavour = "mocha",
  background = {
    light = "latte",
    dark = "mocha",
  },
  transparent_background = true,
  float = {
    transparent = false,
    solid = false,
  },
  term_colors = false,
  dim_inactive = {
    enabled = false,
    shade = "dark",
    percentage = 0.15,
  },
  no_italic = true,
  no_bold = false,
  no_underline = false,
})

vim.cmd.colorscheme("catppuccin")

-- telescope

local telescope = require("telescope")

telescope.setup({
  defaults = {
    file_ignore_patterns = { "node_modules", ".git/" },
  },
  extensions = {
    fzf = {}
  }
})

pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")

-- keymaps

vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>g", builtin.live_grep, { desc = "Grep text" })
vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>h", builtin.help_tags, { desc = "Help" })
vim.keymap.set("n", "<leader>n", function()
  require("telescope.builtin").find_files({
    cwd = vim.fn.expand("~/.config"),
  })
end, { desc = "Find in ~/.config" })
