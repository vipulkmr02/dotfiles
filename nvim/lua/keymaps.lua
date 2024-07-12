vim.g.mapleader = ' '
opts = { noremap = true, silent = true }

-- % EDITOR starts %
vim.keymap.set('n', '<leader>w', ':write<cr>', opts)
vim.keymap.set('n', '<leader>e', ':edit ', opts)
vim.keymap.set('n', '<leader>q', ':quit<cr>', opts)
vim.keymap.set('n', '<leader>Q', ':quit!<cr>', opts)
vim.keymap.set({'n', 'i', 'v'}, '<M-;>', '<ESC>', opts)
vim.keymap.set('n', '<leader>s', '<c-w>', opts)
vim.keymap.set('n', '<leader>r', ':source ~/.config/nvim/init.lua<cr>', opts)
vim.keymap.set('n', '<leader>N', ':nohl<cr>', opts)
vim.keymap.set('n', '<leader>E', ':Ex<cr>', opts)
vim.keymap.set('n', '<M-,>', '<C-o>', opts)
vim.keymap.set('n', '<M-.>', '<C-i>', opts)
vim.keymap.set('n', '<leader><space>', '@', opts)
vim.keymap.set('n', '<leader>Y', '0vyp', opts)
-- % EDITOR ends %

-- % SPLITS start %
vim.keymap.set('n', '<leader>_', ':vsplit<cr>', opts)
vim.keymap.set('n', '<leader>-', ':split<cr>', opts)
vim.keymap.set('n', '<leader>j', '<c-w>j', opts)
vim.keymap.set('n', '<leader>k', '<c-w>k', opts)
vim.keymap.set('n', '<leader>l', '<c-w>l', opts)
vim.keymap.set('n', '<leader>h', '<c-w>h', opts)
vim.keymap.set('n', '<leader>J', '<c-w>J', opts)
vim.keymap.set('n', '<leader>K', '<c-w>K', opts)
vim.keymap.set('n', '<leader>L', '<c-w>L', opts)
vim.keymap.set('n', '<leader>H', '<c-w>H', opts)
-- % SPLITS end %

-- % TABS start %
vim.keymap.set('n', '<leader>\\N', ':tabnew<cr>', opts)
vim.keymap.set('n', '<leader>\\n', ':tabnext<cr>', opts)
vim.keymap.set('n', '<leader>\\p', ':tabprev<cr>', opts)
-- % TABS end %

-- % BUFFERS start %
vim.keymap.set('n', '<leader>bn', ':bnext<cr>', opts)
vim.keymap.set('n', '<leader>bp', ':bprev<cr>', opts)
-- % BUFFERS end %

-- % PLUGINS start %
vim.keymap.set('n', '<leader>pm', ':Mason<cr>', opts)
vim.keymap.set('n', '<leader>ptt', ':TroubleToggle<cr>', opts)
vim.keymap.set('n', '<leader>ptw', ':TroubleToggle workleader_diagnostics<cr>', opts)
vim.keymap.set('n', '<leader>ptd', ':TroubleToggle document_diagnostics<cr>', opts)
vim.keymap.set('n', '<leader>ptq', ':TroubleToggle quickfix<cr>', opts)
vim.keymap.set('n', '<leader>ptl', ':TroubleToggle loclist<cr>', opts)
vim.keymap.set('n', '<leader>ptr', ':TroubleRefresh<cr>', opts)
vim.keymap.set('n', '<leader><F3>', ':NvimTreeToggle<cr>', opts)
vim.keymap.set('n', '<leader><F5>', ':UndotreeToggle<cr>', opts)
vim.keymap.set('n', '<leader><F2>', ':Beacon<cr>', opts)
-- % PLUGINS end %

-- % TELESCOPE start %
vim.keymap.set('n', '<leader>tf', ':Telescope find_files<cr>', opts)
vim.keymap.set('n', '<leader>tg', ':Telescope live_grep<cr>', opts)
vim.keymap.set('n', '<leader>tb', ':Telescope buffers<cr>', opts)
vim.keymap.set('n', '<leader>ta', ':Telescope aerial<cr>', opts)
vim.keymap.set('n', '<leader>tt', ':Telescope <cr>', opts)
-- % TELESCOPE end %

-- % GITSIGNS start %
vim.keymap.set({'n', 'v'}, '<leader>Ghs', ':Gitsigns stage_hunk<cr>', opts)
vim.keymap.set('n', '<leader>Gbs', ':Gitsigns stage_buffer<cr>', opts)
vim.keymap.set('n', '<leader>Ghu', ':Gitsigns undo_stage_hunk<cr>', opts)
vim.keymap.set('n', '<leader>Ghn', ':Gitsigns next_hunk<cr>', opts)
vim.keymap.set('n', '<leader>Ghp', ':Gitsigns prev_hunk<cr>', opts)
vim.keymap.set('n', '<leader>GhP', ':Gitsigns preview_hunk<cr>', opts)
vim.keymap.set('n', '<leader>Gtb', ':Gitsigns toggle_current_line_blame<cr>', opts)
vim.keymap.set('n', '<leader>Gts', ':Gitsigns toggle_signs<cr>', opts)
vim.keymap.set('n', '<leader>Gtn', ':Gitsigns toggle_numhl<cr>', opts)
-- % GITSIGNS end %
