" Options
let mapleader=" "
let g:netrw_banner=0

" Commands
set tabstop=4
set shiftwidth=4
set nowrap
set scrolloff=5
set incsearch
set relativenumber
set number
syntax on


" normal
nnoremap <leader>s <c-w>
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>Q :q!<CR>
nnoremap <leader>r :source ~/.vimrc<CR>
nnoremap <M-.> :bn<CR>
nnoremap <M-,> :bp<CR>
nnoremap <M-t> :term<CR>
nnoremap <M-t> :term<CR>

" splits
nnoremap <leader>- :split<CR>
nnoremap <leader>_ :vsplit<CR>
nnoremap <leader>h <c-w>h<CR>
nnoremap <leader>j <c-w>j<CR>
nnoremap <leader>k <c-w>k<CR>
nnoremap <leader>l <c-w>l<CR>
nnoremap <leader>H <c-w>H<CR>
nnoremap <leader>J <c-w>J<CR>
nnoremap <leader>K <c-w>K<CR>
nnoremap <leader>L <c-w>L<CR>
