local lsp_zero = require('lsp-zero')

local lsp_icons = {
    error = ' ',
    warn = ' ',
    hint = '⚑ ',
    info = ' '
}

local diagnosticsEnabled = true

local function lspToggleDiagnostics()
    if diagnosticsEnabled then
        vim.diagnostic.config({
            virtual_text = true,
        })
        lsp_zero.set_sign_icons(lsp_icons)
        diagnosticsEnabled = false
    else
        vim.diagnostic.config({
            virtual_text = false,
            signs = false,
            update_on_insert = true
        })
        diagnosticsEnabled = true
    end
end

lspToggleDiagnostics()
vim.api.nvim_create_user_command("LspToggleDiagnostics", lspToggleDiagnostics, { nargs = 0 })

require('lspconfig').pylsp.setup({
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
