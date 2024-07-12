TRANSPARENCY = false
COLORS='kanagawa-dragon'

vim.cmd("colorscheme "..COLORS)
tabs = 4
vim.opt.tabstop = tabs
vim.opt.shiftwidth = tabs
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.wrap = false
vim.opt.laststatus = 3
vim.opt.scrolloff = 4
vim.cmd('hi FloatBorder guibg=None')
vim.cmd('hi Float guibg=None')
vim.cmd('hi TelescopeBorder guibg=None')
