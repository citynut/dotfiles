#!/bin/bash
set -e

DOTFILES_DIR="$HOME/.dotfiles"

echo "🔧 Installing dotfiles from $DOTFILES_DIR"

# -----------------------------------------
# 1. 链接 zsh、alias、exports、gitconfig 等
# -----------------------------------------
ln -sf $DOTFILES_DIR/.zshrc $HOME/.zshrc
ln -sf $DOTFILES_DIR/.aliases $HOME/.aliases
ln -sf $DOTFILES_DIR/.exports $HOME/.exports
ln -sf $DOTFILES_DIR/.gitconfig $HOME/.gitconfig
ln -sf $DOTFILES_DIR/starship.toml $HOME/.config/starship.toml

mkdir -p $HOME/.config

# -----------------------------------------
# 2. 安装 oh-my-zsh（容器内第一次）
# -----------------------------------------
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "📦 Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# -----------------------------------------
# 3. 安装 starship（容器 shell 主题）
# -----------------------------------------
if ! command -v starship >/dev/null 2>&1; then
    echo "🌟 Installing Starship prompt..."
    curl -sS https://starship.rs/install.sh | sh
fi

echo "🎉 Dotfiles installation completed!"