call plug#begin('~/.config/nvim/plugdir/')

Plug 'scrooloose/nerdtree', { 'on': 'NERDTreeToggle' }
Plug 'tpope/vim-surround'
Plug 'ervandew/supertab'
Plug 'morhetz/gruvbox'
Plug 'xuhdev/vim-latex-live-preview', { 'for': 'tex' }
Plug 'junegunn/goyo.vim'

call plug#end()

set nocompatible
filetype on
set encoding=utf-8

" COLORS
syntax on               " Enable syntax highlighting

" SPACES & TABS
set expandtab           " Indent with spaces, not tabs
set shiftwidth=4
set softtabstop=4       " number of spaces in tab when editing
set tabstop=4           " number of visual spaces per TAB

" UI CONFIG
set number              " show line numbers
set relativenumber      " show relative line numbers
set cursorline          " highlight current line
filetype indent on      " load filetype-specific indent files
set wildmenu            " visual autocomplete for command menu
set showmatch           " highlight matching [{()}]
set laststatus=2        " adds statusbar
set hlsearch            " highlights search results
set title               " FIND OUT WHAT THIS DOES

" FOLDING
set foldenable          " enable folding

" MOVEMENT

" highlight last inserted text
nnoremap gV `[v`]

" OTHER

" Use case insensitive search, except when using capital letters
set ignorecase
set smartcase

" Allow backspacing over autoindent, line breaks and start of insert action
set backspace=indent,eol,start
 
" When opening a new line and no filetype-specific indenting is enabled, keep
" the same indent as the line you're currently on. Useful for READMEs, etc.
set autoindent

" Enable use of the mouse for all modes
set mouse=a

" Map Y to act like D and C, i.e. to yank until EOL, rather than act as yy,
" which is the default
map Y y$

" Make the backspace button delete ends of lines...
:set backspace=indent,eol,start

" AUTOCOMPLETE
set complete=.,w,b,u,t,i,kspell

" CUSTOM STATUSLINE
set statusline=%F%m%r%h%w[%L][%{&ff}]%y[%p%%][%04l,%04v]
"              | | | | |  |   |      |  |     |    |
"              | | | | |  |   |      |  |     |    +-- current column
"              | | | | |  |   |      |  |     +-- current line
"              | | | | |  |   |      |  +-- current % into file
"              | | | | |  |   |      +-- current syntax
"              | | | | |  |   +-- current fileformat
"              | | | | |  +-- number of lines
"              | | | | +-- preview flag in square brackets
"              | | | +-- help flag in square brackets
"              | | +-- readonly flag in square brackets
"              | +-- rodified flag in square brackets
"              +-- full path to file in the buffer

set clipboard=unnamedplus " yank and paste with system clipboard
set directory-=. " don't store swapfiles in the current directory

let g:livepreview_previewer = 'zathura'
