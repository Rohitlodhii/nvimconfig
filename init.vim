" ========================
"  Basic Settings
" ========================
set number                  " Show line numbers
set relativenumber          " Relative line numbers
set tabstop=4 shiftwidth=4 expandtab
set smartindent
set clipboard=unnamedplus   " Use system clipboard
syntax on
filetype plugin indent on

" ========================
"  Plugins with vim-plug
" ========================
call plug#begin('~/.vim/plugged')

" File explorer
Plug 'preservim/nerdtree'

" Status line
Plug 'nvim-lualine/lualine.nvim'

" Better syntax highlighting
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

" Git integration
Plug 'tpope/vim-fugitive'

" Fuzzy finder (search files, text, buffers, etc.)
Plug 'nvim-telescope/telescope.nvim'
Plug 'nvim-lua/plenary.nvim'   " dependency for telescope

" Autocompletion
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Theme (choose any you like)
Plug 'morhetz/gruvbox'

" Surround text easily
Plug 'tpope/vim-surround'

call plug#end()

" ========================
"  Plugin Config
" ========================
" Set theme
colorscheme gruvbox
set background=dark

" Telescope shortcuts
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>

" NERDTree toggle
nnoremap <C-n> :NERDTreeToggle<CR>

" Use 'jk' or 'jj' in insert mode to exit insert mode
inoremap jk <Esc>
inoremap jj <Esc>


" Lualine
lua << END
require('lualine').setup()
END

