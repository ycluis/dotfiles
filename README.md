# dotfiles

Personal dotfiles managed with symlinks.

## Structure

```
shell/          # zsh config (.zshrc, .zprofile, custom functions)
git/            # git config (.gitconfig)
install.sh      # symlinks everything into ~
```

## Setup

```bash
git clone <repo-url> ~/Workspace/repo/dotfiles
cd ~/Workspace/repo/dotfiles
./install.sh
```

Existing files are backed up to `~/.dotfiles_backup/` before being replaced.
