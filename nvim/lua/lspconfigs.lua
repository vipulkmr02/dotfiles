local lsp_zero =  require('lsp-zero')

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
            signs = false
        })
        diagnosticsEnabled = true
    end
end

lspToggleDiagnostics()
vim.api.nvim_create_user_command("LspToggleIcons", lspToggleDiagnostics, { nargs = 0 })
