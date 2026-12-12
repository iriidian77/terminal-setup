" iriidian: los colores del canal iriidian77.
" Necesita una terminal con color de 24 bits y `set termguicolors`.

set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'iriidian'

" Paleta: para cambiar un color en todo el tema, cámbialo aquí.
let s:fondo   = '#0a0c0c'
let s:panel   = '#121716'
let s:linea   = '#161d1c'
let s:borde   = '#1d2625'
let s:selec   = '#2b3b39'
let s:gris    = '#7e8783'
let s:hueso   = '#e8e6df'
let s:verde   = '#35f0a1'
let s:teal    = '#5eead4'
let s:indigo  = '#818cf8'
let s:rosa    = '#f0abfc'
let s:rojo    = '#ff5c57'
let s:nada    = 'NONE'

function! s:c(grupo, texto, fondo, ...) abort
  let l:estilo = a:0 > 0 ? a:1 : 'NONE'
  let l:subrayado = a:0 > 1 ? ' guisp=' . a:2 : ''
  execute 'highlight' a:grupo 'guifg=' . a:texto 'guibg=' . a:fondo
        \ 'gui=' . l:estilo 'cterm=' . l:estilo . l:subrayado
endfunction

" --- editor ---
call s:c('Normal',        s:hueso,  s:fondo)
call s:c('LineNr',        s:gris,   s:nada)
call s:c('CursorLine',    s:nada,   s:linea)
call s:c('CursorLineNr',  s:teal,   s:linea, 'bold')
call s:c('SignColumn',    s:gris,   s:nada)
call s:c('ColorColumn',   s:nada,   s:panel)
call s:c('VertSplit',     s:borde,  s:nada)
call s:c('EndOfBuffer',   s:borde,  s:nada)
call s:c('NonText',       s:borde,  s:nada)
call s:c('SpecialKey',    s:borde,  s:nada)
call s:c('Visual',        s:nada,   s:selec)
call s:c('Search',        s:fondo,  s:rosa)
call s:c('IncSearch',     s:fondo,  s:teal)
call s:c('CurSearch',     s:fondo,  s:teal)
call s:c('MatchParen',    s:teal,   s:selec, 'bold')
call s:c('Folded',        s:gris,   s:panel)
call s:c('Directory',     s:indigo, s:nada)
call s:c('Title',         s:rosa,   s:nada, 'bold')
call s:c('Question',      s:teal,   s:nada)
call s:c('MoreMsg',       s:teal,   s:nada)
call s:c('ModeMsg',       s:gris,   s:nada)
call s:c('ErrorMsg',      s:rojo,   s:nada)
call s:c('WarningMsg',    s:rosa,   s:nada)

" --- menús, pestañas y barra de estado ---
call s:c('Pmenu',         s:hueso,  s:linea)
call s:c('PmenuSel',      s:fondo,  s:teal)
call s:c('PmenuSbar',     s:nada,   s:borde)
call s:c('PmenuThumb',    s:nada,   s:gris)
call s:c('WildMenu',      s:fondo,  s:teal)
call s:c('TabLine',       s:gris,   s:panel)
call s:c('TabLineFill',   s:gris,   s:panel)
call s:c('TabLineSel',    s:teal,   s:fondo, 'bold')
call s:c('StatusLine',    s:hueso,  s:linea)
call s:c('StatusLineNC',  s:gris,   s:panel)
call s:c('StatusLineTerm',   s:hueso, s:linea)
call s:c('StatusLineTermNC', s:gris,  s:panel)
call s:c('ModoNormal',    s:fondo,  s:teal,   'bold')
call s:c('ModoInsertar',  s:fondo,  s:verde,  'bold')
call s:c('ModoVisual',    s:fondo,  s:rosa,   'bold')
call s:c('ModoComando',   s:fondo,  s:indigo, 'bold')
call s:c('BarraError',    s:rojo,   s:linea,  'bold')

" --- código ---
call s:c('Comment',       s:gris,   s:nada, 'italic')
call s:c('String',        s:verde,  s:nada)
call s:c('Constant',      s:rosa,   s:nada)
call s:c('Identifier',    s:hueso,  s:nada)
call s:c('Function',      s:teal,   s:nada)
call s:c('Statement',     s:indigo, s:nada)
call s:c('Operator',      s:gris,   s:nada)
call s:c('PreProc',       s:rosa,   s:nada)
call s:c('Type',          s:teal,   s:nada)
call s:c('Special',       s:rosa,   s:nada)
call s:c('Delimiter',     s:hueso,  s:nada)
call s:c('Underlined',    s:indigo, s:nada, 'underline')
call s:c('Error',         s:rojo,   s:nada)
call s:c('Todo',          s:rosa,   s:nada, 'bold')
call s:c('SpellBad',      s:nada,   s:nada, 'undercurl', s:rojo)
call s:c('SpellCap',      s:nada,   s:nada, 'undercurl', s:indigo)
call s:c('SpellRare',     s:nada,   s:nada, 'undercurl', s:rosa)
call s:c('SpellLocal',    s:nada,   s:nada, 'undercurl', s:teal)

" --- comparar archivos (vimdiff) ---
call s:c('DiffAdd',       s:verde,  s:panel)
call s:c('DiffDelete',    s:rojo,   s:panel)
call s:c('DiffChange',    s:nada,   s:panel)
call s:c('DiffText',      s:fondo,  s:indigo)

" --- errores que marca el servidor de lenguaje (vim-lsp) ---
call s:c('LspErrorText',         s:rojo,   s:nada, 'bold')
call s:c('LspWarningText',       s:rosa,   s:nada, 'bold')
call s:c('LspInformationText',   s:indigo, s:nada)
call s:c('LspHintText',          s:gris,   s:nada)
call s:c('LspErrorVirtualText',       s:rojo,   s:nada, 'italic')
call s:c('LspWarningVirtualText',     s:rosa,   s:nada, 'italic')
call s:c('LspInformationVirtualText', s:indigo, s:nada, 'italic')
call s:c('LspHintVirtualText',        s:gris,   s:nada, 'italic')
call s:c('LspErrorHighlight',       s:nada, s:nada, 'undercurl', s:rojo)
call s:c('LspWarningHighlight',     s:nada, s:nada, 'undercurl', s:rosa)
call s:c('LspInformationHighlight', s:nada, s:nada, 'undercurl', s:indigo)
call s:c('LspHintHighlight',        s:nada, s:nada, 'undercurl', s:gris)
call s:c('lspReference',            s:nada, s:selec)

" --- árbol de archivos (NERDTree) ---
call s:c('NERDTreeDir',          s:indigo, s:nada)
call s:c('NERDTreeDirSlash',     s:borde,  s:nada)
call s:c('NERDTreeOpenable',     s:teal,   s:nada)
call s:c('NERDTreeClosable',     s:teal,   s:nada)
call s:c('NERDTreeCWD',          s:gris,   s:nada)
call s:c('NERDTreeExecFile',     s:verde,  s:nada)

" Colores de la terminal que se abre dentro de Vim.
let g:terminal_ansi_colors = [
      \ s:fondo, s:rojo, s:verde, s:rosa, s:indigo, s:rosa, s:teal, s:hueso,
      \ s:gris,  s:rojo, s:verde, s:rosa, s:indigo, s:rosa, s:teal, '#ffffff']
