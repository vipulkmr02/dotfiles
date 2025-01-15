Global = vim.g
Option = vim.opt
Tabs = 4
-- Global options
-- Appearance
Global.colors_name = 'github_dark'
Global.adwaita_darker = false     -- for darker version
Global.adwaita_transparent = true -- makes the background transparent
Global.borderBGclean = true
Global.noBG = true
Global.have_nerd_font = true
Global.netrw_banner = false
Global.notes_mode = false
Global.autoread = true
Global.mapleader = ' '
Global.maplocalleader = ' '
-- !! Global options

Option.autochdir = true
Option.expandtab = false         -- 'expandtab' converts tabs to spaces
Option.number = true
Option.relativenumber = true
Option.scrolloff = 4

Option.shiftwidth = Tabs
Option.tabstop = Tabs
Option.softtabstop = Tabs
Option.smartindent = true
-- Option.spell = true
-- Option.spelllang = "en_us"

Option.syntax = "on"
Option.wrap = false
Option.inccommand = "split"

Option.backup = false
Option.swapfile = true

Option.hlsearch = true
Option.incsearch = true

Option.termguicolors = true
Option.ignorecase = true
Option.smartcase = true
Option.showmode = true

Option.undofile = true
Option.breakindent = true
Option.updatetime = 1000

Option.splitright = true
Option.splitbelow = true
Option.cmdheight = 0
Option.cmdwinheight = 5

Option.list = true
Option.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
Option.linebreak = true

Option.timeoutlen = 500
Option.lazyredraw = true
Option.fillchars="eob:·"
Option.laststatus = 3

-- checkpoint requires
require('lazy-installer')
require('lazy').setup({ { import = 'plugins' }, { import = 'plugins.lsp' } })
require('keymaps')
require('lspconfigs')
require('functions')
require('autocmds')

SetThemeWT(Global.colors_name)
