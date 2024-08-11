return { 
	'williamboman/mason.nvim',
	'williamboman/mason-lspconfig.nvim',
	{ 'VonHeikemen/lsp-zero.nvim', branch = 'v3.x' },
	'neovim/nvim-lspconfig',
	'hrsh7th/cmp-nvim-lsp',
	'hrsh7th/nvim-cmp',
	'L3MON4D3/LuaSnip',
	config = function()
		vim.diagnostic.config({ update_in_insert = true })
		local lsp_zero = require('lsp-zero')

		lsp_zero.on_attach(function(client, bufnr)
			lsp_zero.default_keymaps({ buffer = bufnr })
		end)

		require("mason").setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗"
				}
			}
		})

		require("mason-lspconfig").setup()
		require("mason-lspconfig").setup_handlers({
			function(server_name)
				require("lspconfig")[server_name].setup {}
			end,
		})

		local cmp = require('cmp')
		local cmp_action = require('lsp-zero').cmp_action()

		cmp.setup({
			window = {
				completion = cmp.config.window.bordered(),
				documentation = cmp.config.window.bordered(),
			},
			mapping = cmp.mapping.preset.insert({
				['<C-Space>'] = cmp.mapping.complete(),
				['<C-f>'] = cmp_action.luasnip_jump_forward(),
				['<C-b>'] = cmp_action.luasnip_jump_backward(),
				['<C-u>'] = cmp.mapping.scroll_docs(-4),
				['<C-d>'] = cmp.mapping.scroll_docs(4),
			}),
			snippet = {
				expand = function(args)
					require('luasnip').lsp_expand(args.body)
				end,
			},
		})

		-- local lsp_no_icons = {
		--   error = '',
		--   warn = '',
		--   hint = '',
		--   info = ''
		-- }
		local lsp_icons = {
			error = ' ',
			warn = ' ',
			hint = '⚑ ',
			info = ' '
		}

		local lspDiagnostics = false

		local function lspToggleDiagnostics()
			if lspDiagnostics then
				lsp_zero.set_sign_icons(lsp_icons)
				lspDiagnostics = false
			else
				vim.diagnostic.config({
					virtual_text = false,
					signs = false
				})
				lspDiagnostics = true
			end
		end

		lspToggleDiagnostics()
		vim.api.nvim_create_user_command("LspToggleIcons", lspToggleDiagnostics, { nargs = 0 })
	end

}
