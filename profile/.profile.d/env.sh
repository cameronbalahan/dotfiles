# Custom user environment variables for both bash and zsh.

# Sensible $PATH should include user binary directories (last argument gets highest priority).
path_munge "$HOME/go/bin" "$HOME/.bin" "$HOME/bin" "$HOME/.local/bin"

export EDITOR="vim"
export VISUAL="vim"

#export TERM=xterm-256color
if [ -t 0 ]; then
	GPG_TTY="$(tty 2>/dev/null || true)"
	export GPG_TTY
fi
