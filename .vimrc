"
"     Configuração de VIM básica e funcional
"
"     by José Melo
"


" Gerais
set nocompatible                 "desativa compatibilidade com vi
filetype plugin indent on
syntax on
set termguicolors
set number
set relativenumber
set mouse=a                      "ativa o mouse
set showcmd
set cursorline
set clipboard=unnamedplus        "melhora o copiar e colar
set backspace=indent,eol,start
set hidden
set wildmenu


" Indentação - usa espaço no lugar de tab
set autoindent
set expandtab
set tabstop=4
set shiftwidth=4
set smartindent


" Melhora as pesquisas
set ignorecase
set smartcase
set incsearch
set hlsearch

let mapleader = '='     " MINHA TECLA LEADER

" salva e sai
inoremap <leader>w <ESC>:wq<CR>    
" sai
nnoremap <leader>q <ESC>:q<CR>

" move a linha para cima ou para baixo
nnoremap <A-Up> :m .-2<CR>==
nnoremap <A-Down> :m .+1<CR>==

" alterna entre arquivos
nnoremap <C-l> :bnext<CR>
nnoremap <C-h> :bprevious<CR>


call plug#begin('~/.vim/plugged')

Plug 'preservim/nerdtree'                          "(!) explorador de arquivos
Plug 'tpope/vim-fugitive'                          "(!) plugin para git
Plug 'tpope/vim-surround'                          "(!) melhora o uso de parênteses
Plug 'jiangmiao/auto-pairs'                        "(!) melhora o uso de parênteses
Plug 'dense-analysis/ale'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}    "(!) autocomplete
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'sheerun/vim-polyglot'                        "(!) melhora o highlight de syntax
Plug 'ryanoasis/vim-devicons'
Plug 'tomasiser/vim-code-dark'
Plug 'Yggdroot/indentLine'
Plug 'joshdick/onedark.vim'
Plug 'bling/vim-bufferline'

call plug#end()


"
"     Visuais
"
colorscheme onedark
let g:airline_theme = 'dark'
let g:airline#extensions#tabline#enabled = 1
set showtabline=2
" Linhas de indentação
let g:indentLine_char = '│'
let g:indentLine_showFirstIndentLevel = 1
let g:indent_blankline_show_current_context = v:true

" Usar tab para autocompletar
inoremap <silent><expr> <Tab>
      \ coc#pum#visible() ? coc#pum#confirm() : "\<Tab>"

inoremap <silent><expr> <S-Tab>
      \ coc#pum#visible() ? coc#pum#prev(1) : "\<S-Tab>"


" Abre o explorador de arquivos
nnoremap <C-m> :NERDTreeToggle<CR>


