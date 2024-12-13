return {
  'nvim-telescope/telescope.nvim',
  config = {
    defaults = {
      prompt_prefix = '   ',
      selection_strategy = 'reset',
      sorting_strategy = 'ascending',
      layout_config = {
        width = 0.8,
        height = 0.9,
      }
    },
    pickers = {
      find_files = {
        theme = "dropdown",
        file_ignore_patterns = {}
      },
    },
  }
}
