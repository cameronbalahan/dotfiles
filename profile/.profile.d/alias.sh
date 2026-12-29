# Sensible command defaults for both bash and zsh.

# tweaks
alias diff="diff -uN --color=auto"
alias grep="grep --color=auto"
alias ip="ip --color=auto"
if ls --color=auto /dev/null >/dev/null 2>&1; then
	alias ls="ls -h --color=auto"
	alias la="ls -lha --color=auto"
else
	alias ls="ls -hG"
	alias la="ls -lhaG"
fi

# muscle memory
alias unstow="stow -D"

# Inspiration from https://frantic.im/cdtmp/ and grml-zsh-config's cdt
# Usage: cdtmp [foo]
cdtmp() {
	builtin cd "$(mktemp -d "/tmp/$USER-${1:+$1-}XXXXXX")" || return
	builtin pwd
}
