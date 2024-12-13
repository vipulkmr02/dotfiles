return {
    {
        'williamboman/mason.nvim',
        config = function()
            require('mason').setup()
        end
    },
    {
        'williamboman/mason-lspconfig.nvim',
        config = function()
            require('mason-lspconfig').setup({
                ensure_installed = {
                    'angularls',
                    'lua_ls',
                    'vtsls',
                    'html',
                    'cssls',
                    'somesass_ls',
                    'jsonls',
                    'emmet_ls',
                    'bashls',
                    'ruff',
                    'typos_lsp'
                },
                handlers = {
                    function(server_name)
                        require('lspconfig')[server_name].setup({})
                    end,
                }
            })
        end
    }
}
