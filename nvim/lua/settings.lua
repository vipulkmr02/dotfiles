local theme = 'tokyonight-moon'
local tabs = 4
local borderBGclean = true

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

local function changeColors(color)
	vim.cmd("colorscheme " .. color)
	if borderBGclean then
		vim.cmd('hi FloatBorder guibg=None')
		vim.cmd('hi Float guibg=None')
		vim.cmd('hi TelescopeBorder guibg=None')
	end
end

changeColors(theme)
