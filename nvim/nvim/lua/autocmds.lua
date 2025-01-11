
-- Autocmds: keep all autocmds here

vim.api.nvim_create_autocmd("FileType", {
  -- TODO: This autocmd is not worikng
    pattern =  {"trouble" },
    callback = function()
      vim.o.relativenumber = true
      vim.o.wrap = true
    end,
})
vim.api.nvim_create_autocmd("FileType", {
    pattern =  {"netrw" },
    callback = function()
      vim.o.relativenumber = true
    end,
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "html", "css", "json", "javascript", "lua", "markdown" },
    callback = function()
        vim.bo.tabstop = 2
        vim.bo.shiftwidth = 2
        vim.bo.expandtab = true
    end,
})
