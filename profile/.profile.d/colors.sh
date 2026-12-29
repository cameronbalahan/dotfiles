# Readable directory colors for both BSD ls (macOS) and GNU ls (Linux).
# Uses bold cyan for directories and magenta for symlinks so folders stay
# legible on dark terminal backgrounds without relying on dark ANSI blue.

export CLICOLOR=1
export LSCOLORS="Gxfxcxdxbxegedabagacad"

if [ "${TERM:-dumb}" != "dumb" ]; then
	if command -v dircolors >/dev/null 2>&1; then
		eval "$({
			dircolors -p | command grep -Ev '^(DIR|LINK|OTHER_WRITABLE|STICKY)[[:space:]]'
			printf 'DIR 01;36\nLINK 01;35\nOTHER_WRITABLE 30;42\nSTICKY 30;46\n'
		} | dircolors -b -)"
	fi
	if [ -z "${LS_COLORS:-}" ]; then
		# Fallback when dircolors is absent (e.g. macOS) or does not match $TERM
		# (used by bash readline colored-stats and zsh completions).
		export LS_COLORS="rs=0:di=01;36:ln=01;35:pi=40;33:so=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:su=37;41:sg=30;43:tw=30;42:ow=30;42:st=30;46:ex=01;32"
	fi
fi
