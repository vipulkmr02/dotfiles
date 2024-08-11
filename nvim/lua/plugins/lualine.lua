-- function to show total lines in lualine
local function total_lines()
	return vim.api.nvim_buf_line_count(0)
end

return { {
	'nvim-lualine/lualine.nvim',
	dependencies = { 'nvim-tree/nvim-web-devicons' },
	opts = {
		sections = {
			lualine_a = { 'filename' },
			lualine_b = { 'diff', 'diagnostics' },
			lualine_c = {},
			lualine_x = {},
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
			section_separators = { left = '', right = '' },
		}
	}
} }
