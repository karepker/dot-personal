" Okay this file isn't even loaded when vim is starting? What the hell is the
" documentation smoking?
if getline(1) =~# '^---$'
	set filetype=jekyll_markdown
endif
