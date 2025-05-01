return {
  'stevearc/aerial.nvim',
  opts = {},
  -- Optional dependencies
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons"
  },
  init = function()
    require("aerial").setup({
      on_attach = function(bufnr)
        local aerial = require("aerial")
        -- aerial.on_attach(bufnr)
        -- vim.keymap.set("n", "<leader>t", function() aerial.toggle() end, { buffer = bufnr })
        -- vim.keymap.set("n", "<leader>r", function() aerial.rename() end, { buffer = bufnr })
        -- vim.keymap.set("n", "<leader>f", function() aerial.find_file() end, { buffer = bufnr })
        -- Just lualine integration
      end
    })
  end
}
