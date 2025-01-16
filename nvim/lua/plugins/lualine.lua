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
      lualine_c = { 'filetype' },
      lualine_x = { 'selectioncount', 'tabnine' },
      lualine_y = { 'branch', 'lsp_progress' },
      lualine_z = { 'location', total_lines }
    },
    extensions = {
      'trouble',
      'quickfix',
      'mason',
      'man',
      'lazy',
      'fzf',
      'fugitive',
      'nvim-dap-ui'
    },
    options = {
      -- Circular
      -- component_separators = { left = '|', right = '|' },
      -- section_separators = { left = '', right = '' },

      -- Slanting
      -- component_separators = { left = '', right = '' },
      -- section_separators = { left = '', right = '' },

      -- Pointed
      -- component_separators = { left = '', right = '' },
      -- section_separators = { left = '', right = '' },

      -- No 
      section_separators = { left = '', right = '' },
      component_separators = { left = '│', right = '│' },
    }
  }
} }
