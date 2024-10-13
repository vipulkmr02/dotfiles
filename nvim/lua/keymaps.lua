local setMap = vim.keymap.set
local opts = { noremap = true, silent = true }

setMap({'n', 'v'}, '<Space>', '<Nop>')
-- % EDITOR starts %
setMap('n', '<leader>w', ':write<cr>', opts)
setMap('n', '<leader>q', ':quit<cr>', opts)
setMap('n', '<leader>Q', ':quit!<cr>', opts)
setMap({ 'n', 'i', 'v' }, '<M-;>', '<ESC>', opts)
setMap('n', '<leader>s', '<c-w>', opts)
setMap('n', '<leader>r', ':so ~/.config/nvim/init.lua<cr>', opts)
setMap('n', '<leader>N', ':nohl<cr>', opts)
setMap('n', '<leader>E', ':Ex<cr>', opts)
setMap('n', '<M-,>', '<C-o>', opts)
setMap('n', '<M-.>', '<C-i>', opts)
setMap('n', '<leader><space>', '@', opts)
setMap('n', '<leader>Y', '0vyp', opts)
setMap('n', '<M-t>', ':term bash<CR>', opts)
setMap('v', 'J', ':m \'>+1<CR>gv=gv', opts) -- NOTE: this keymaps move selected block down & also re-indents them
setMap('v', 'K', ':m \'<-2<CR>gv=gv', opts) -- NOTE: this keymaps move selected block up & also re-indents them
-- % EDITOR ends %

-- % SPLITS start %
setMap('n', '<leader>_', ':vsplit<cr>', opts)
setMap('n', '<leader>-', ':split<cr>', opts)
setMap('n', '<leader>j', '<c-w>j', opts)
setMap('n', '<leader>k', '<c-w>k', opts)
setMap('n', '<leader>l', '<c-w>l', opts)
setMap('n', '<leader>h', '<c-w>h', opts)
setMap('n', '<leader>J', '<c-w>J', opts)
setMap('n', '<leader>K', '<c-w>K', opts)
setMap('n', '<leader>L', '<c-w>L', opts)
setMap('n', '<leader>H', '<c-w>H', opts)
-- % SPLITS end %

-- % TABS start %
setMap('n', '<leader>\\N', ':tabnew<cr>', opts)
setMap('n', '<leader>\\n', ':tabnext<cr>', opts)
setMap('n', '<leader>\\p', ':tabprev<cr>', opts)
-- % TABS end %

-- % BUFFERS start %
setMap('n', '<leader>bn', ':bnext<cr>', opts)
setMap('n', '<leader>bp', ':bprev<cr>', opts)
-- % BUFFERS end %

-- % PLUGINS start %
setMap('n', '<leader>pm', ':Mason<cr>', opts)
setMap('n', '<leader>Tt', ':Trouble<cr>', opts)
setMap('n', '<leader>Tw', ':Trouble workleader_diagnostics<cr>', opts)
setMap('n', '<leader>Td', ':Trouble document_diagnostics<cr>', opts)
setMap('n', '<leader>Tq', ':Trouble quickfix<cr>', opts)
setMap('n', '<leader>Tl', ':Trouble loclist<cr>', opts)
setMap('n', '<leader>ptr', ':TroubleRefresh<cr>', opts)
setMap('n', '<leader><F3>', ':NvimTreeToggle<cr>', opts)
setMap('n', '<leader><F5>', ':UndotreeToggle<cr>', opts)
setMap('n', '<leader><F2>', ':Beacon<cr>', opts)
-- % PLUGINS end %

-- % TELESCOPE start %
setMap('n', '<leader>tf', ':Telescope find_files<cr>', opts)
setMap('n', '<leader>tg', ':Telescope live_grep<cr>', opts)
setMap('n', '<leader>tb', ':Telescope buffers<cr>', opts)
setMap('n', '<leader>ta', ':Telescope aerial<cr>', opts)
setMap('n', '<leader>tt', ':Telescope <cr>', opts)
-- % TELESCOPE end %

-- % GITSIGNS start %
setMap({ 'n', 'v' }, '<leader>Ghs', ':Gitsigns stage_hunk<cr>', opts)
setMap('n', '<leader>Gbs', ':Gitsigns stage_buffer<cr>', opts)
setMap('n', '<leader>Ghu', ':Gitsigns undo_stage_hunk<cr>', opts)
setMap('n', '<leader>Ghn', ':Gitsigns next_hunk<cr>', opts)
setMap('n', '<leader>Ghp', ':Gitsigns prev_hunk<cr>', opts)
setMap('n', '<leader>GhP', ':Gitsigns preview_hunk<cr>', opts)
setMap('n', '<leader>Gtb', ':Gitsigns toggle_current_line_blame<cr>', opts)
setMap('n', '<leader>Gts', ':Gitsigns toggle_signs<cr>', opts)
setMap('n', '<leader>Gtn', ':Gitsigns toggle_numhl<cr>', opts)
-- % GITSIGNS end %


-- % MY FUNCTIONS start %
setMap('n', '<leader><F1>', ':lua minimal<CR>', opts)
-- % MY FUNCTIONS end %
