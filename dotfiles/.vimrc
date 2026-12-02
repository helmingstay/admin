" Minimal vim inside the container (admin branch "carya-incus"): carya's .vimrc without plugins
" (pathogen, slime, airline, solarized), GUI settings, or host-specific build mappings.

set nocp
set history=500
set backspace=2
set mouse=
set mousehide
set noerrorbells

" Files and views
filetype on
filetype plugin on
set viewoptions=folds,cursor
set viminfo='1000,f1,:1000,/1000
au BufWinLeave ?* mkview
au BufWinEnter ?* if get(v:argv, 1, '') != '' | silent loadview | endif

" Editing
set softtabstop=4 shiftwidth=4 tabstop=4 expandtab
set virtualedit=block
set nostartofline
set wildmode=longest,list,full
set wildmenu

" Search
set ignorecase
set incsearch
set showmatch
set mat=5

" Display
syntax enable
set background=dark
set title
set ttyfast
set showcmd
set showmode
set ruler
set report=0
set laststatus=2
set statusline=%<%f\ %y\ %h%m%r%=%-14.(%l,%c%V%)\ %P
hi StatusLineNC ctermfg=cyan

" Keys (from carya)
nnoremap <C-p> <C-a>
inoremap <C-y> <C-\><C-o>:w<cr>
noremap <C-y> :w<cr>
nnoremap @W :w<ENTER>
nnoremap <C-n> <C-w><C-w>
iab <expr> #t strftime("%c")
