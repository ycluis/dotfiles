#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

backup_and_link() {
  local src="$1"
  local dest="$2"

  if [[ -e "$dest" || -L "$dest" ]]; then
    mkdir -p "$BACKUP_DIR"
    echo "  Backing up $dest -> $BACKUP_DIR/"
    mv "$dest" "$BACKUP_DIR/"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "  Linked $dest -> $src"
}

link_file() { backup_and_link "$DOTFILES_DIR/$1" "$2"; }

echo "Installing dotfiles from $DOTFILES_DIR"
echo ""

echo "==> Shell"
link_file "shell/.zshrc"    "$HOME/.zshrc"
link_file "shell/.zprofile" "$HOME/.zprofile"
link_file "shell/.zsh"      "$HOME/.zsh"

echo ""
echo "==> Git"
link_file "git/.gitconfig" "$HOME/.gitconfig"

echo ""
echo "==> Claude Code"
link_file "claude-code/commands" "$HOME/.claude/commands"
link_file "claude-code/skills"   "$HOME/.claude/skills"

echo ""
VSCODE_DIR="$HOME/Library/Application Support/Code/User"
echo "==> VS Code"
link_file "vscode/settings.json" "$VSCODE_DIR/settings.json"

echo ""
echo "Done! Backups (if any) saved to $BACKUP_DIR"
echo "Restart your shell or run: source ~/.zshrc"
