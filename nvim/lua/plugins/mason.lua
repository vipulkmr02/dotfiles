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
                    'lua_ls',
                    'tsserver',
                    'html',
                    'cssls',
                    'jsonls',
                    'emmet_ls',
                    'bashls',
                    'pylsp'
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
