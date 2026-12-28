" Terraform/Terragrunt plan output (terragrunt show -no-color tfplan > plan.txt)
" Also handles run-all output where lines are prefixed like "[nomad] terraform: "
" and newer terragrunt logs like "14:11:10.547 STDOUT [unit] terraform: "
if exists("b:current_syntax") | finish | endif

" optional log prefix + indentation:
"   "[unit] terraform: "  |  "HH:MM:SS.mmm STDOUT [unit] terraform: " (any part optional)
let s:pre = '\%(\%(\d\d:\d\d:\d\d\S*\s\+\)\=\%(STDOUT\s\+\|STDERR\s\+\)\=\%(\[[^]]*\]\s\+\)\=\%(terraform\|tofu\):\|\[[^]]*\]\s\+\S\+:\)'
let s:p = '\%(^' . s:pre . '\=\s*\)\@<='

exe 'syn match tfAdd     /' . s:p . '+ .*/'
exe 'syn match tfDel     /' . s:p . '- .*/'
exe 'syn match tfChange  /' . s:p . '\~ .*/'
exe 'syn match tfReplace /' . s:p . '\%(-\/+\|+\/-\) .*/'
exe 'syn match tfRead    /' . s:p . '<= .*/'
exe 'syn match tfComment /' . s:p . '#.*/'
exe 'syn match tfSummary /' . s:p . 'Plan: .*/'
exe 'syn match tfPrefix /^' . s:pre . '/'
syn match tfForces   /# forces replacement/ containedin=ALL
syn match tfArrow    / -> / containedin=ALL
syn match tfKnown    /(known after apply)\|(sensitive value)/ containedin=ALL

hi def tfAdd      guifg=#9ece6a ctermfg=green
hi def tfDel      guifg=#f7768e ctermfg=red
hi def tfChange   guifg=#e0af68 ctermfg=yellow
hi def tfReplace  guifg=#bb9af7 ctermfg=magenta
hi def tfRead     guifg=#7dcfff ctermfg=cyan
hi def tfComment  guifg=#7aa2f7 ctermfg=blue gui=bold
hi def tfForces   guifg=#f7768e ctermfg=red gui=bold,underline
hi def tfArrow    guifg=#ff9e64 ctermfg=208 gui=bold
hi def tfKnown    guifg=#565f89 ctermfg=gray gui=italic
hi def tfPrefix   guifg=#565f89 ctermfg=gray
hi def tfSummary  gui=bold cterm=bold

let b:current_syntax = "tfplan"
