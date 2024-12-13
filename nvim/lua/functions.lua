-- Functions

function NotesModeToggle()
    if (vim.g.notes_mode == false) then
        vim.g.notes_mode = true
        vim.opt.relativenumber = false
        vim.opt.number = false
        vim.opt.laststatus = 0
        vim.opt.wrap = true
        vim.opt.wrapmargin = 80
    else
        vim.g.notes_mode = false
        vim.opt.relativenumber = true
        vim.opt.number = true
        vim.opt.laststatus = 3
        vim.opt.wrap = false
        vim.opt.wrapmargin = 80
    end
end

vim.keymap.set('n', '<leader>fmn', ':lua NotesMode()<CR>', { silent = true })

function EditConfig()
    vim.cmd([[set autochdir]])
    vim.cmd([[edit $MYNVIMRC]])
    vim.cmd([[set noautochdir]])
end

vim.keymap.set('n', '<leader>fe', ':lua EditConfig()<CR>', { silent = true })

-- AutoCmds
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "html", "css", "json", "javascript", "lua", "markdown" },
    callback = function()
        vim.bo.tabstop = 2
        vim.bo.shiftwidth = 2
        vim.bo.expandtab = true
    end,
})
