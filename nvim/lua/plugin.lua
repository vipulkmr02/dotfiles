require('lazy').setup({
	-- FUNCTIONALTITY
	{ 'windwp/nvim-ts-autotag' },
	{
		'nvim-telescope/telescope.nvim',
		dependencies = 'nvim-lua/plenary.nvim'
	},
	{ 'codota/tabnine-nvim' },
	'mbbill/undotree',
	'DanilaMihailov/beacon.nvim',

	-- COLORS
	'folke/tokyonight.nvim',
	'rebelot/kanagawa.nvim',
	'projekt0n/github-nvim-theme',
	{ 'rose-pine/neovim', name = 'rose-pine-colorscheme' },
	'rafi/awesome-vim-colorschemes',

	-- UI
	{
		'nvim-lualine/lualine.nvim',
		dependencies = { 'nvim-tree/nvim-web-devicons' }
	},
	'lukas-reineke/indent-blankline.nvim',
})
