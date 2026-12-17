#!/usr/bin/env bash
# Master dotfiles symlink installer for ThinkPad T480 (Debian 13 + i3 + monochrome)
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
    local src="$REPO/$1"
    local dst="$HOME/$2"
    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
    printf "  linked  ~/%s\n" "$2"
}

echo "Linking dotfiles from $REPO..."

# Desktop / WM
link "desktop/i3/config"                      ".config/i3/config"
link "desktop/i3/workspace-1-layout.json"     ".config/i3/workspace-1-layout.json"
link "desktop/i3status/config"                ".config/i3status/config"
link "desktop/picom/picom.conf"               ".config/picom/picom.conf"
link "desktop/rofi/config.rasi"               ".config/rofi/config.rasi"
link "desktop/wallpapers/decalius.jpg"        ".config/wallpaper.jpg"

# Terminal & Tools
link "dotfiles/kitty/kitty.conf"              ".config/kitty/kitty.conf"
link "dotfiles/fastfetch/config.jsonc"        ".config/fastfetch/config.jsonc"
link "dotfiles/dunst/dunstrc"                 ".config/dunst/dunstrc"
link "dotfiles/yazi/yazi.toml"                ".config/yazi/yazi.toml"
link "dotfiles/yazi/theme.toml"               ".config/yazi/theme.toml"
link "dotfiles/btop/btop.conf"                ".config/btop/btop.conf"
link "dotfiles/btop/themes/tokyo-black.theme" ".config/btop/themes/tokyo-black.theme"

# Music (MPD + rmpc)
link "dotfiles/music/mpd.conf"                ".config/mpd/mpd.conf"
link "dotfiles/music/rmpc-config.ron"         ".config/rmpc/config.ron"
link "dotfiles/music/rmpc-monochrome.ron"     ".config/rmpc/themes/monochrome.ron"

# Bash prompt
PROMPT_LINE='[ -f "$HOME/projects/linux/dotfiles/bash/prompt.sh" ] && source "$HOME/projects/linux/dotfiles/bash/prompt.sh"'
if [ -f "$HOME/.bashrc" ] && ! grep -Fq "dotfiles/bash/prompt.sh" "$HOME/.bashrc"; then
    printf "\n# Monochrome prompt\n%s\n" "$PROMPT_LINE" >> "$HOME/.bashrc"
    echo "  added   prompt.sh to ~/.bashrc"
fi

# Ensure scripts are executable
chmod +x "$REPO"/scripts/*.sh 2>/dev/null || true

echo ""
echo "Done! Optional system scripts (run with sudo on a fresh install):"
echo "  sudo $REPO/scripts/setup-t480-hardware.sh"
echo "  sudo $REPO/scripts/install-i3lock-color.sh"
echo "  sudo $REPO/scripts/setup-login-screen.sh"
echo "  sudo $REPO/scripts/setup-grub.sh"
