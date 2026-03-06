#!/bin/bash

# Nerd Fonts Installer for Linux Mint
# Installs popular Nerd Fonts to ~/.local/share/fonts/
# Run with: chmod +x install-nerd-fonts.sh && ./install-nerd-fonts.sh

set -e  # Exit on error

FONTS_DIR="$HOME/.local/share/fonts"
NERDFONTS_URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download"

# Popular fonts (add more as needed)
FONTS=(
    "Hack"
    "FiraCode"
    "JetBrainsMono"
    "Meslo"
)

mkdir -p "$FONTS_DIR"

install_font() {
    local font="$1"
    local zip_file="${font}.zip"
    
    echo "Installing $font Nerd Font..."
    
    if command -v curl >/dev/null 2>&1; then
        curl -L -o "$zip_file" "$NERDFONTS_URL/$zip_file"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$zip_file" "$NERDFONTS_URL/$zip_file"
    else
        echo "Error: curl or wget required"
        exit 1
    fi
    
    unzip -o -j "$zip_file" "*.ttf" "*.otf" -d "$FONTS_DIR"
    rm "$zip_file"
}

# Interactive menu
echo "Nerd Fonts Installer"
echo "Available fonts: ${FONTS[*]}"
echo "1. Install all fonts"
echo "2. Install specific font"
read -p "Choose option (1-2): " choice

if [[ "$choice" == "1" ]]; then
    for font in "${FONTS[@]}"; do
        install_font "$font"
    done
elif [[ "$choice" == "2" ]]; then
    read -p "Enter font name (e.g., Hack): " font_name
    install_font "$font_name"
else
    echo "Invalid choice"
    exit 1
fi

# Refresh font cache
fc-cache -fv

echo "✅ Installation complete!"
echo "Restart your terminal and select a Nerd Font in preferences."
echo "Test: echo -e \"\uebc0 \uea76 \ue7a6\""
