# Homebrew: The Missing Package Manager for macOS (or Linux)
# https://brew.sh

# Use `brew --prefix` for the Homebrew prefix:
#   /opt/homebrew for Apple Silicon Macs
#   /usr/local for Intel Macs
#
# Guarded by $HOMEBREW_PREFIX so this stays idempotent.
if [ -z "$HOMEBREW_PREFIX" ]; then
	if [ -x /opt/homebrew/bin/brew ]; then
		eval "$(/opt/homebrew/bin/brew shellenv)"
	elif [ -x /usr/local/bin/brew ]; then
		eval "$(/usr/local/bin/brew shellenv)"
	fi
fi
