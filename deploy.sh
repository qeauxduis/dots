#!/bin/bash

# Simple dotfiles deployment script

DOTFILES_DIR="$HOME/dotfiles"

echo "Deploying dotfiles..."

# Create symlinks for each dotfile
ln -sf "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
ln -sf "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/vimrc" "$HOME/.vimrc"

echo "Done!"
