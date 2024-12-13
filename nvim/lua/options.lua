local opt = vim.opt
local tabs = 4

-- Global options
vim.g.have_nerd_font = true
vim.g.netrw_banner = false
vim.g.notes_mode = false

opt.expandtab = true
opt.laststatus = 3
opt.number = true
opt.relativenumber = true
opt.scrolloff = 4
opt.autoread = true

opt.shiftwidth = tabs
opt.tabstop = tabs
opt.softtabstop = tabs
opt.smartindent = true

opt.syntax = "on"
opt.wrap = false
opt.inccommand = "split"

opt.backup = false
opt.swapfile = true

opt.hlsearch = true
opt.incsearch = true

opt.termguicolors = true
opt.ignorecase = true
opt.smartcase = true
opt.showmode = true

opt.undofile = true
opt.breakindent = true
opt.updatetime = 1000

opt.splitright = true
opt.splitbelow = true
opt.cmdheight = 1
opt.cmdwinheight = 5

opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
opt.linebreak = true
