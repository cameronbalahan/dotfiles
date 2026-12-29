# dotfiles

Time probably better spent doing other things.

Personal dotfiles organized into per-tool directories and linked into `~` with manual symlinks.

## Setup

Clone with submodules into `~/.dotfiles` (or run `git -C ~/.dotfiles submodule update --init --recursive` afterward). Keep `~/.profile.d`, `~/.bashrc.d`, `~/.zshrc.d`, and `~/.ssh/config.d` as real directories with file-level symlinks so machine-local or overlay files do not land inside this repository:

```sh
git clone --recursive https://github.com/cameronbalahan/dotfiles.git ~/.dotfiles
mkdir -p ~/.profile.d ~/.bashrc.d ~/.zshrc.d ~/.zsh ~/.gnupg ~/.ssh/config.d

# Profile (shared by bash and zsh)
ln -sf ~/.dotfiles/profile/.profilerc ~/.profilerc
ln -sf ~/.dotfiles/profile/.inputrc ~/.inputrc
ln -sf ~/.dotfiles/profile/.hushlogin ~/.hushlogin
ln -sf ~/.dotfiles/profile/.profile.d/*.sh ~/.profile.d/

# Bash
ln -sf ~/.dotfiles/bash/.bash_profile ~/.bash_profile
ln -sf ~/.dotfiles/bash/.bashrc ~/.bashrc
ln -sf ~/.dotfiles/bash/.bashrc.d/*.bash ~/.bashrc.d/

# Git, GPG, SSH
ln -sf ~/.dotfiles/git/.gitconfig ~/.gitconfig
ln -sf ~/.dotfiles/git/.gitconfig_personal ~/.gitconfig_personal
ln -sf ~/.dotfiles/git/.gitignore_global ~/.gitignore_global
ln -sf ~/.dotfiles/git/.profile.d/git.sh ~/.profile.d/
ln -sf ~/.dotfiles/gpg/.gnupg/gpg.conf ~/.gnupg/gpg.conf
ln -sf ~/.dotfiles/gpg/.gnupg/gpg-agent.conf ~/.gnupg/gpg-agent.conf
ln -sf ~/.dotfiles/ssh/.ssh/config ~/.ssh/config

# Tmux and Vim
ln -sf ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -sf ~/.dotfiles/tmux/.tmux.conf.local ~/.tmux.conf.local
ln -sf ~/.dotfiles/vim/.vimrc ~/.vimrc
ln -sf ~/.dotfiles/vim/.vimrc_plugins ~/.vimrc_plugins

# Zsh (optional)
ln -sf ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -sf ~/.dotfiles/zsh/.zshrc.local ~/.zshrc.local
ln -sf ~/.dotfiles/zsh/.zshrc.d/*.zsh ~/.zshrc.d/
ln -sfn ~/.dotfiles/zsh/.zsh/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
ln -sfn ~/.dotfiles/zsh/.zsh/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
```

Optional Linux-only configs (link only if used): `chromium/.config/chromium-flags.conf`, `drive/.driverc`.

## Where to put changes

- **Cross-machine `PATH` and env vars:** `profile/.profile.d/env.sh` using `path_munge` and `$HOME` (loaded by both bash and zsh).
- **Directory colors:** `profile/.profile.d/colors.sh` (sets both BSD `LSCOLORS` and GNU `LS_COLORS`).
- **Machine-local or overlay settings:** Symlink or place extra files inside `~/.profile.d/`, `~/.bashrc.d/`, `~/.zshrc.d/`, or `~/.ssh/config.d/` without editing tracked files. Use `~/.gitconfig.local` for untracked per-machine Git overrides (such as disabling `commit.gpgsign` on hosts without the GPG key).
- **Personal vs. overlay Git email:** Repositories under `~/.dotfiles` or pointing to `github.com/cameronbalahan` apply `git/.gitconfig_personal` after any optional overlay config.
- **Adding or removing files:** After pulling new files, symlink them into `~`. After pulling deletions, remove any now-dangling symlink under `~`.
