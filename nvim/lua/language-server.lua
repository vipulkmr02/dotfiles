-- local nvim_lsp = vim.lsp.config;
local lsp_zero = require('lsp-zero')

-- code's changed
-- lsp_zero.set_sign_icons({ error = '', warn = '', hint = '', info = '' })

lsp_zero.ui({
  float_border = 'rounded',
  sign_text = {
    error = '',
    warn = 'W',
    hint = 'H',
    info = 'I',
  },
})

-- INFO: This function became unusable
-- so I am ditching it

-- local function lspToggleDiagnostics()
--   if DiagnosticsEnabled then
--     vim.diagnostic.config({
--       virtual_text = true,
--     })
--     DiagnosticsEnabled = false
--   else
--     vim.diagnostic.config({
--       virtual_text = false,
--       signs = false,
--       update_on_insert = true
--     })
--     DiagnosticsEnabled = true
--   end
-- end

-- vim.api.nvim_create_user_command("LspToggleDiagnostics", lspToggleDiagnostics, { nargs = 0 })

vim.lsp.config('pylsp', {
  settings = {
    pylsp = {
      pyflakes = { enabled = true },
      pycodestyle = { enabled = true, ignore = { "E501" }, maxLineLength = 88 },
      mccabe = { enabled = false },
      autopep8 = { enabled = false },
      jedi_symbols = { enabled = true, all_scopes = true },
      mypy = { enabled = true }
    }
  }
})

vim.lsp.config('html', {
  settings = {
    html = {
      format = {
        wrapLineLength = 80,
        wrapAttributes = "force",
      },
      linkedEditing = true
    }
  }
})

vim.lsp.config('denols', {
  on_attach = on_attach,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    on_dir(util.root_pattern("deno.json", "deno.jsonc")(fname))
  end,
})

vim.lsp.config('ts_ls', {
  on_attach = on_attach,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    on_dir(util.root_pattern("package.json")(fname))
  end,
  single_file_support = false
})
