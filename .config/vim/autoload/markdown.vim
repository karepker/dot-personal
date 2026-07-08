" Functions for editing standard markdown documents.

" Expands the markdown image on the current line into a <figure> block, reusing
" its alt text as the caption. `![A red barn](barn.jpg)` becomes a figure with
" the text mirrored into both the img alt attribute and a <figcaption>.
function! markdown#ExpandFigure()
	let l:matches = matchlist(getline('.'), '^\(\s*\)!\[\(.\{-}\)\](\(.\{-}\))\s*$')
	if empty(l:matches)
		echohl WarningMsg
		echo 'No markdown image (![alt](url)) on this line.'
		echohl None
		return
	endif
	let [l:indent, l:caption, l:src] = l:matches[1:3]
	let l:alt = substitute(l:caption, '"', '\&quot;', 'g')
	call setline('.', l:indent . '<figure>')
	call append(line('.'), [
				\ l:indent . '  <img src="' . l:src . '" alt="' . l:alt . '">',
				\ l:indent . '  <figcaption>' . l:caption . '</figcaption>',
				\ l:indent . '</figure>'])
endfunction
