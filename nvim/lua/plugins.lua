require('lazy').setup({
	-- FUNCTIONALTITY
	'lewis6991/gitsigns.nvim',
	'kylechui/nvim-surround',
	{
		'folke/todo-comments.nvim',
		dependencies = { 'nvim-lua/plenary.nvim' }
	},
	{
		'numToStr/Comment.nvim',
		lazy = false,
	},
	{ 'nvim-treesitter/nvim-treesitter' },
	{ 'windwp/nvim-ts-autotag' },
	{ 'williamboman/mason.nvim' },
	{ 'williamboman/mason-lspconfig.nvim' },
	{ 'VonHeikemen/lsp-zero.nvim',        branch = 'v3.x' },
	{ 'neovim/nvim-lspconfig' },
	{ 'hrsh7th/cmp-nvim-lsp' },
	{ 'hrsh7th/nvim-cmp' },
	{ 'L3MON4D3/LuaSnip' },
	{
		'folke/trouble.nvim',
		dependencies = 'nvim-tree/nvim-web-devicons',
		cmd = 'Trouble'
	},
	{
		'nvim-telescope/telescope.nvim',
		dependencies = 'nvim-lua/plenary.nvim'
	},
	{ 'codota/tabnine-nvim' },
	'nvim-tree/nvim-tree.lua',
	'mbbill/undotree',
	{ "rcarriga/nvim-dap-ui", dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" } },
	"mfussenegger/nvim-dap",
	"jay-babu/mason-nvim-dap.nvim",
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" }
	},
	"DanilaMihailov/beacon.nvim",

	-- COLORS
	'folke/tokyonight.nvim',
	'rebelot/kanagawa.nvim',
	'projekt0n/github-nvim-theme',
	{ 'rose-pine/neovim', name = 'rose-pine-colorscheme' },
	'rafi/awesome-vim-colorschemes',

	-- UI
	{
		'startup-nvim/startup.nvim',
		requires = { 'nvim-telescope/telescope.nvim', 'nvim-lua/plenary.nvim' },
	},
	{
		'nvim-lualine/lualine.nvim',
		dependencies = { 'nvim-tree/nvim-web-devicons' }
	},
	'lukas-reineke/indent-blankline.nvim',
})


-- Configurations
require('todo-comments').setup(
	{
		signs = true, -- show icons in the signs column
		sign_priority = 8, -- sign priority
		-- keywords recognized as todo comments
		keywords = {
			FIX = {
				icon = ' ', -- icon used for the sign, and in search results
				color = 'error', -- can be a hex color, or a named color (see below)
				alt = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' }, -- a set of other keywords that all map to this FIX keywords
				-- signs = false, -- configure signs for some keywords individually
			},
			TODO = { icon = ' ', color = 'info' },
			HACK = { icon = ' ', color = 'warning' },
			WARN = { icon = ' ', color = 'warning', alt = { 'WARNING' } },
			PERF = { icon = ' ', alt = { 'OPTIM', 'PERFORMANCE', 'OPTIMIZE' } },
			NOTE = { icon = ' ', color = 'hint', alt = { 'INFO' } },
			TEST = { icon = '⏲ ', color = 'test', alt = { 'TESTING', 'PASSED', 'FAILED' } },
		},
		gui_style = {
			fg = 'NONE', -- The gui style to use for the fg highlight group.
			bg = 'BOLD', -- The gui style to use for the bg highlight group.
		},
		merge_keywords = true, -- when true, custom keywords will be merged with the defaults
		-- highlighting of the line containing the todo comment
		-- * before: highlights before the keyword (typically comment characters)
		-- * keyword: highlights of the keyword
		-- * after: highlights after the keyword (todo text)
		highlight = {
			multiline = true,      -- enable multine todo comments
			multiline_pattern = '^.', -- lua pattern to match the next multiline from the start of the matched keyword
			multiline_context = 10, -- extra lines that will be re-evaluated when changing a line
			before = '',           -- 'fg' or 'bg' or empty
			keyword = 'wide',      -- 'fg', 'bg', 'wide', 'wide_bg', 'wide_fg' or empty. (wide and wide_bg is the same as bg, but will also highlight surrounding characters, wide_fg acts accordingly but with fg)
			after = 'fg',          -- 'fg' or 'bg' or empty
			pattern = [[.*<(KEYWORDS)\s*:]], -- pattern or table of patterns, used for highlighting (vim regex)
			comments_only = true,  -- uses treesitter to match keywords in comments only
			max_line_len = 400,    -- ignore lines longer than this
			exclude = {},          -- list of file types to exclude highlighting
		},
		-- list of named colors where we try to extract the guifg from the
		-- list of highlight groups or use the hex color if hl not found as a fallback
		colors = {
			error = { 'DiagnosticError', 'ErrorMsg', '#DC2626' },
			warning = { 'DiagnosticWarn', 'WarningMsg', '#FBBF24' },
			info = { 'DiagnosticInfo', '#2563EB' },
			hint = { 'DiagnosticHint', '#10B981' },
			default = { 'Identifier', '#7C3AED' },
			test = { 'Identifier', '#FF00FF' }
		},
		search = {
			command = 'rg',
			args = {
				'--color=never',
				'--no-heading',
				'--with-filename',
				'--line-number',
				'--column',
			},
			-- regex that will be used to match keywords.
			-- don't replace the (KEYWORDS) placeholder
			pattern = [[\b(KEYWORDS):]], -- ripgrep regex
			-- pattern = [[\b(KEYWORDS)\b]], -- match without the extra colon. You'll likely get false positives
		},
	})

require('Comment').setup({
	---Add a space b/w comment and the line
	padding = true,
	---Whether the cursor should stay at its position
	sticky = true,
	---Lines to be ignored while (un)comment
	ignore = nil,
	---LHS of toggle mappings in NORMAL mode
	toggler = {
		---Line-comment toggle keymap
		line = 'gcc',
		---Block-comment toggle keymap
		block = 'gbc',
	},
	---LHS of operator-pending mappings in NORMAL and VISUAL mode
	opleader = {
		---Line-comment keymap
		line = 'gc',
		---Block-comment keymap
		block = 'gb',
	},
	---LHS of extra mappings
	extra = {
		---Add comment on the line above
		above = 'gcO',
		---Add comment on the line below
		below = 'gco',
		---Add comment at the end of line
		eol = 'gcA',
	},
	---Enable keybindings
	---NOTE: If given `false` then the plugin won't create any mappings
	mappings = {
		---Operator-pending mapping; `gcc` `gbc` `gc[count]{motion}` `gb[count]{motion}`
		basic = true,
		---Extra mapping; `gco`, `gcO`, `gcA`
		extra = true,
	},
	---Function to call before (un)comment
	pre_hook = nil,
	---Function to call after (un)comment
	post_hook = nil,
})
require('nvim-surround').setup()
require('lsp')
require('nvim-treesitter').setup()
require('settings')

-- function to show total lines in lualine
local function total_lines()
	return vim.api.nvim_buf_line_count(0)
end
require('lualine').setup({
	sections = {
		lualine_a = { 'filename' },
		lualine_b = { 'diff', 'diagnostics' },
		lualine_c = { },
		lualine_x = { },
		lualine_y = { 'branch', 'selectioncount' },
		lualine_z = { 'location', total_lines }
	},
	extensions = { 'mason', 'man', 'lazy', 'fzf', 'fugitive' },
	options = {
		-- Slanting
		-- component_separators = { left = '', right = '' },
		-- section_separators = { left = '', right = '' },

		-- Pointed
		component_separators = { left = '', right = '' },
		section_separators = { left = '', right = ''},
	}
})
require('tabnine').setup({
	disable_auto_comment = true,
	accept_keymap = '<M-c>',
	dismiss_keymap = '<M-]>',
	debounce_ms = 800,
	suggestion_color = { gui = '#808080', cterm = 244 },
	exclude_filetypes = { 'TelescopePrompt', 'NvimTree' },
	log_file_path = nil, -- absolute path to Tabnine log file
})
require('nvim-tree').setup()
require('gitsigns').setup({
	current_line_blame = true,
	current_line_blame_opts = {
		delay = 500,
		virt_text_pos = 'eol'
	}
})

require("trouble").setup({
	auto_open = true,
	auto_preview = false
})

require('ibl').setup()
require('nvim-treesitter.configs').setup({
	ensure_installed = { "html", "javascript", "typescript", "xml" }, -- Add languages as needed
	highlight = {
		enable = true,
	},
	autotag = {
		enable = true,
	},
})
local hp = require("harpoon")
hp:setup()
local opts = { noremap = true, silent = true }
vim.keymap.set('n', '<leader>a', function() hp:list():add() end, opts)
vim.keymap.set('n', '<leader>1', function() hp:list():select(1) end, opts)
vim.keymap.set('n', '<leader>2', function() hp:list():select(2) end, opts)
vim.keymap.set('n', '<leader>3', function() hp:list():select(3) end , opts)
vim.keymap.set('n', '<leader>4', function() hp:list():select(4) end, opts)
vim.keymap.set("n", "<leader>e", function() hp.ui:toggle_quick_menu(hp:list()) end)
require("dap-config")
