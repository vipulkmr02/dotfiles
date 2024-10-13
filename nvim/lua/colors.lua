local theme = 'github_dark_high_contrast'
local borderBGclean = true

local function changeColors(color)
	vim.cmd("colorscheme " .. color)
	if borderBGclean then
		vim.cmd('hi FloatBorder guibg=None')
		vim.cmd('hi Float guibg=None')
		vim.cmd('hi TelescopeBorder guibg=None')
	end
end

changeColors(theme)

-- Transparent Elements
vim.cmd('hi FloatBorder guibg=None')
vim.cmd('hi Float guibg=None')
vim.cmd('hi TelescopeBorder guibg=None')
