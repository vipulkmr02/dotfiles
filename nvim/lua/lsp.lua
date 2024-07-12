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

local lsp_no_icons = {
  error = '',
  warn = '',
  hint = '',
  info = ''
}
local lsp_icons = {
  error = ' ',
  warn = ' ',
  hint = '⚑ ',
  info = ' '
}

local enable_lsp_icons = true

local function lsp_toggle_icons()
	if enable_lsp_icons then
		lsp_zero.set_sign_icons(lsp_icons)
		enable_lsp_icons = false
	else
		lsp_zero.set_sign_icons(lsp_no_icons)
		enable_lsp_icons = true
	end
end

lsp_toggle_icons()
vim.api.nvim_create_user_command("LspToggleIcons", lsp_toggle_icons, { nargs = 0 })
