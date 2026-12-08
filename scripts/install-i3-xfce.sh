#!/usr/bin/env bash
set -euo pipefail

# Install and enable the XFCE 4.20 + i3 hybrid desktop & Kitty setup.
# Usage:
#   ./scripts/install-i3-xfce.sh          # install packages, symlink configs, configure XFCE session
#   ./scripts/install-i3-xfce.sh --live   # also switch WM from xfwm4 to i3 immediately in current X11 session

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PKG_FILE="$REPO_ROOT/packages/desktop-i3.txt"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
LIVE_SWITCH=false

if [[ "${1:-}" == "--live" ]]; then
  LIVE_SWITCH=true
fi

echo "==> Installing required Debian packages from $PKG_FILE..."
mapfile -t PKGS < <(grep -v '^\s*#' "$PKG_FILE" | grep -v '^\s*$')
sudo apt-get update
sudo apt-get install -y "${PKGS[@]}"

link_config() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"

  if [[ -L "$dst" ]] && [[ "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    echo "    [ok] $dst already linked"
    return
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/"
    echo "    [backup] moved old $dst -> $BACKUP_DIR/"
  fi

  ln -s "$src" "$dst"
  echo "    [link] $dst -> $src"
}

echo "==> Linking configuration files..."
link_config "$REPO_ROOT/desktop/i3/config" "$HOME/.config/i3/config"
link_config "$REPO_ROOT/desktop/i3/workspace-1-layout.json" "$HOME/.config/i3/workspace-1-layout.json"
link_config "$REPO_ROOT/desktop/rofi/config.rasi" "$HOME/.config/rofi/config.rasi"
link_config "$REPO_ROOT/desktop/picom/picom.conf" "$HOME/.config/picom/picom.conf"
link_config "$REPO_ROOT/dotfiles/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
link_config "$REPO_ROOT/dotfiles/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
link_config "$REPO_ROOT/dotfiles/btop/btop.conf" "$HOME/.config/btop/btop.conf"
link_config "$REPO_ROOT/dotfiles/btop/themes/tokyo-black.theme" "$HOME/.config/btop/themes/tokyo-black.theme"

echo "==> Configuring XFCE 4.20 to use i3 instead of xfwm4..."
xfconf-query -c xfce4-session -p /sessions/Failsafe/Client0_Command -n -a -t string -s "i3"
xfconf-query -c xfce4-session -p /sessions/Failsafe/Count -n -t int -s 4

# Clear cached XFCE session so xfwm4 / xfdesktop do not auto-respawn
if [[ -d "$HOME/.cache/sessions" ]]; then
  rm -rf "$HOME/.cache/sessions/"*
fi

# Set Kitty as XFCE default terminal
mkdir -p "$HOME/.config/xfce4"
HELPERS_RC="$HOME/.config/xfce4/helpers.rc"
if [[ -f "$HELPERS_RC" ]] && grep -q '^TerminalEmulator=' "$HELPERS_RC"; then
  sed -i 's/^TerminalEmulator=.*/TerminalEmulator=kitty/' "$HELPERS_RC"
else
  printf 'TerminalEmulator=kitty\n' >> "$HELPERS_RC"
fi

echo "==> Done!"
if [[ "$LIVE_SWITCH" == true ]]; then
  echo "==> Switching live X11 window manager to i3..."
  pkill -x xfdesktop || true
  pkill -x xfwm4 || true
  sleep 0.5
  nohup i3 >/dev/null 2>&1 &
  echo "    i3 is now running. See $REPO_ROOT/desktop/CHEATSHEET.md for shortcuts."
else
  echo "    Log out and log back into XFCE to start using i3,"
  echo "    OR run '$0 --live' to switch right now."
  echo "    Shortcuts guide: $REPO_ROOT/desktop/CHEATSHEET.md"
fi
