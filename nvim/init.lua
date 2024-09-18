vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require('options')
require('lazy-installer')
require('lazy').setup('plugins')
require('keymaps')
require('colors')
require('lspconfigs')
require('functions')
