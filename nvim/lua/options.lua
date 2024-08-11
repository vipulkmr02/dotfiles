local opt = vim.opt
local global = vim.g
local tabs = 4

global.mapleader = ' '
opt.expandtab = true
opt.laststatus = 3
opt.number = true
opt.relativenumber = true
opt.scrolloff = 4
opt.shiftwidth = tabs
opt.syntax = "on"
opt.tabstop = tabs
opt.wrap = false
opt.inccommand = "split"
opt.ruler = true

