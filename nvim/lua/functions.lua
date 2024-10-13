function editConfig()
	vim.cmd([[set autochdir]])
	vim.cmd([[edit $MYNVIMRC]])
	vim.cmd([[set noautochdir]])
end

function reloadConfig()
	vim.cmd([[source ~/.$MYNVIMRC]])
end

-- Keymaps
vim.keymap.set('n', '<leader>fe', ':lua editConfig()<CR>')
vim.keymap.set('n', '<leader>fr', ':lua reloadConfig()<CR>')
