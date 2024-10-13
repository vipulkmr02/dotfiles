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
                    'tsserver',
                    'html',
                    'cssls',
                    'jsonls',
                    'emmet_ls',
                    'bashls',
                    'ruff'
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
