#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="$HOME/.local/share/icons/hippie"
echo -e "\033[0;34m[*] Downloading icons to $TARGET_DIR\033[0m"
mkdir -p "$TARGET_DIR"
echo -e "\033[0;32m[+] Created $TARGET_DIR\033[0m"
cp -rv icons/hippie/* "$TARGET_DIR"
gtk-update-icon-cache -f -t "$TARGET_DIR" || true
echo -e "\033[0;32m[+] Icons is downloaded to $TARGET_DIR\033[0m"
if [ -f "$HOME/.bashrc" ]; then
    mv "$HOME/.bashrc" "$HOME/.bashrc.bak"
    echo -e "\033[0;32m[+] Old .bashrc saved as .bashrc.bak\033[0m"
fi
cp 'terminal/(bash settings).bashrc.txt' "$HOME/.bashrc"
echo -e "\033[0;32m[+] Bash settings is saved to $HOME/.bashrc\033[0m"
echo -e "\033[0;34m[*] Installing fastfetch\033[0m"
sudo pacman -S --needed --noconfirm fastfetch
mkdir -p "$HOME/.config/fastfetch"
cp -rv terminal/fastfetch/* "$HOME/.config/fastfetch"
echo -e "\033[0;32m[+] Fastfetch settings is saved to $HOME/.config/fastfetch\033[0m"
echo -e "\033[0;34m✨ Installation complete! Enjoy your Hippie Arch! ✌️🌿\033[0m"