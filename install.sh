#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="$HOME/.local/share/icons/hippie"
echo -e "\033[0;34m[*] Downloading icons to $TARGET_DIR"
mkdir -p "$TARGET_DIR"
echo -e "\033[0m[+] Created $TARGET_DIR"
cp -rv icons/hippie/* "$TARGET_DIR"
gtk-update-icon-cache -f -t "$TARGET_DIR" || true
echo -e "\033[0;32m[+] Icons is downloaded to $TARGET_DIR"