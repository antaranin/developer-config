set gdefault
"Ignore the case while searching
set ignorecase
set smartcase


"Highlights the line with the cursor on it
"set cursorline

"Don't redraw during macros so they work faster
set lazyredraw
set hlsearch


" ============================================================================
" Movement
" ============================================================================

" Makes j an g move over visual lines instead of real lines - this means that
" if line is folded it will still move down rather then to the next real line
nnoremap j gj
nnoremap k gk

"Move to the beginnning/end of line as B and E are basically useless normally
"and $ and ^ are uncomfortable
nnoremap B ^
nnoremap E $

vnoremap B ^
vnoremap E $

" Insert mode
inoremap <C-k> <Up>
inoremap <C-j> <Down>
inoremap <C-l> <Right>
inoremap <C-h> <Left>

"Make Ctr + direction change selected window
"map <C-J> <C-W>j<C-W>
"map <C-K> <C-W>k<C-W>
"map <C-H> <C-W>h<C-W>
"map <C-L> <C-W>l<C-W>

" ============================================================================
" Editing
" ============================================================================

" leader is comma
let mapleader=","

" U is redoing
nnoremap U <C-r>
vnoremap U <C-r>

" jf is escape in the INSERT mode
inoremap fj <Esc>
vnoremap fj <Esc>

" Moving blocks of text in visual mode
vnoremap < <gv
vnoremap > >gv
nnoremap < <<
nnoremap > >>

"Visually highlights the block of characters added last time in insert mode
nnoremap gV `[v`]

" Select all text
map <leader>a ggVG

" Copy until the end of the line
noremap Y y$

"Remap <TAB> to indent in normal mode
nnoremap <TAB> >>

"Remap <S-TAB> to de-indent in normal mode
nnoremap <S-TAB> <<

" Select current block
nnoremap <leader>b vi{

" Select current parentheses
nnoremap <leader>p vi(

" Select current string
nnoremap <leader>s vi"

" select current word
nnoremap <leader>w viw

" Delete current string
nnoremap S ci"

" Delete current word
nnoremap W ciw

" Select block, since ctrl v is very much taken on Windows
nnoremap <leader>v <c-v>

" Turn of search highlight
nnoremap <leader>/ :nohl<CR>

nmap n nzz
nmap N Nzz
nmap * *zz
nmap # #zz
vnoremap <leader>D "_d
nnoremap <leader>D "_d
