set pastetoggle=<F2>
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set number
set undofile
set undodir=~/.vim/undodir
filetype plugin indent on
set cindent

" draw a vertical guideline at column 80 and 100
set colorcolumn=80,100
nnoremap <Leader>cc :execute "set colorcolumn=" . (&colorcolumn == "" ? "80,100" : "")<CR>

syntax on

map <esc>OH <home>
cmap <esc>OH <home>
imap <esc>OH <home>
map <esc>OF <end>
cmap <esc>OF <end>
imap <esc>OF <end>
map <C-a> <ESC>^
imap <C-a> <ESC>I
map <C-e> <ESC>$
imap <C-e> <ESC>A

au BufNewFile,BufRead *.js,*.html,*.css,*.yaml
    \ setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab

autocmd FileType c,cpp setlocal noexpandtab tabstop=4 shiftwidth=4 softtabstop=0


augroup Osc52Yank
  autocmd!
  autocmd TextYankPost * if v:event.operator ==# 'y' |
        \ call system('printf "\033]52;c;"' . trim(system('base64 -w0', join(v:event.regcontents, "\n"))) . '"\a" > /dev/tty') |
        \ endif
augroup END
