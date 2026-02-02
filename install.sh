#!/bin/bash

# Dotfiles installation script
# Creates symlinks from dotfiles repo to expected config locations

set -e

DOTFILES_DIR="$HOME/dotfiles"

echo "Installing dotfiles from $DOTFILES_DIR"
echo "========================================"

# Backup existing configs (skip if already a symlink)
backup_if_exists() {
    if [ -e "$1" ] && [ ! -L "$1" ]; then
        mv "$1" "$1.backup.$(date +%Y%m%d%H%M%S)"
        echo "Backed up $1"
    elif [ -L "$1" ]; then
        rm "$1"
        echo "Removed existing symlink $1"
    fi
}

# Create symlink with directory creation
create_symlink() {
    local source="$1"
    local target="$2"

    # Create parent directory if needed
    mkdir -p "$(dirname "$target")"

    backup_if_exists "$target"
    ln -sf "$source" "$target"
    echo "Linked $target -> $source"
}

# Aerospace
create_symlink "$DOTFILES_DIR/aerospace/aerospace.toml" "$HOME/.aerospace.toml"

# Sketchybar
create_symlink "$DOTFILES_DIR/sketchybar" "$HOME/.config/sketchybar"

# Tmux
create_symlink "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"

# Zsh
create_symlink "$DOTFILES_DIR/zsh/zshrc" "$HOME/.zshrc"

# Neovim (if submodule exists)
if [ -d "$DOTFILES_DIR/nvim" ]; then
    create_symlink "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
fi

echo ""
echo "========================================"
echo "Dotfiles installed!"
echo ""
echo "Note: You may need to:"
echo "  - Restart your shell (source ~/.zshrc)"
echo "  - Restart sketchybar (brew services restart sketchybar)"
echo "  - Reload aerospace config (alt+shift+;, then esc)"
echo "  - Reload tmux config (prefix + r)"
