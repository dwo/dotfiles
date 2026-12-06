set notermguicolors
colorscheme vim

set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath = &runtimepath

set signcolumn=no
let g:ale_echo_msg_format = '[%severity%] %code%: %s [%linter%]'
let g:ale_fix_on_save = 1
let g:ale_fixers = {
      \ 'cpp': ['trim_whitespace'],
      \ 'css': ['trim_whitespace'],
      \ 'scss': ['trim_whitespace'],
      \ 'xml': ['trim_whitespace'],
      \ }
let g:ale_set_signs = 0

source ~/.vimrc
