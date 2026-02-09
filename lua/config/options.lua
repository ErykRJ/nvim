-- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Enable true color support
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Disable line wrapping
vim.opt.wrap = false

-- Start horizontal scrolling before text hits minimap (adjusted for smaller minimap)
vim.opt.sidescrolloff = 20

-- Keep 10 lines visible above and below cursor
vim.opt.scrolloff = 10

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})

-- Cmd+S to save (works in normal and insert mode)
vim.keymap.set({'n', 'i'}, '<D-s>', '<Esc>:w<CR>', { desc = 'Save file' })
