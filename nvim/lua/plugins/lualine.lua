local function total_lines()
    return vim.api.nvim_buf_line_count(0)
end

return { {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'filename' },
            lualine_c = { 'diff', 'diagnostics' },
            lualine_x = { 'selectioncount' },
            lualine_y = { 'branch', total_lines, 'lsp_progress' },
            lualine_z = { 'location' }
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
