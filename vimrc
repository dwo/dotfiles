set nomodeline                    " Do not trust per-file editor config

" Presentation
set number                        " I like seeing the line numbers
set nowrap                        " It's cool, I'll scroll horizontally.
set textwidth=120                 " wrap at 120 characters
set colorcolumn=121               " highlight where lines start to get long
set list listchars=trail:·,tab:⇥· " make trailing whitespace visible

" Tabbing and Indentation
set shiftwidth=2
set softtabstop=2
set tabstop=2
set expandtab              " use spaces instead of tabs

" Searching
set ignorecase             " ignore case in searches
set smartcase              "   unless search has a capital letter
set nohlsearch             " don't highlight search results
set wildmode=longest,list  " tab completion for filenames

" Filesystem
set nobackup               " Don't keep backup files
set nowritebackup            " No really
set directory=~/.vimswap/  " Single location for swap files

" Splits
set splitbelow             " Open splits on the bottom
set splitright             "   and on the right

" Input
set iskeyword+=-           " enable tab completion of dashed words
set mouse=                 " disable the mouse in nvim

augroup ExternalChanges
  autocmd!
  " Neovim only checks for external changes on focus and shell commands
  autocmd InsertEnter * checktime %
augroup END

augroup Golang
  autocmd!
  autocmd BufRead *.go setlocal listchars=trail:·,tab:\ \ 
augroup END

augroup Make
  autocmd!
  autocmd FileType make setlocal tabstop=2 softtabstop=2 noexpandtab
augroup END
