" theme.vim

" Define the color plette.
let g:colors_name = 'theme'

" Define color values.
highlight clear
if exists("syntax_on")
  syntax reset
endif

set background=dark

" Normal text
hi Normal guifg=#ffffff guibg=NONE

hi Keyword guifg=#ffffff guibg=NONE gui=bold
hi Constant guifg=#31B091 guibg=NONE gui=bold
" hi Tag guifg=#000000 guibg=NONE
hi Function guifg=#FFFFFF guibg=NONE gui=bold
" hi Identifier guifg=#000000 guibg=NONE
" hi Operator guifg=#000000 guibg=NONE
" hi Todo guifg=#000000 guibg=NONE
hi Type guifg=#31B091 guibg=NONE
