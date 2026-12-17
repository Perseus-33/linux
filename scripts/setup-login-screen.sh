#!/usr/bin/env bash
set -euo pipefail

# Install pure-black Decalius LightDM login screen with top-right blood-red username/password boxes
if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  echo "Run with sudo: sudo $0"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

install -Dm644 "$REPO_DIR/desktop/wallpapers/decalius-lock.png" /usr/share/backgrounds/decalius-login.png
install -Dm644 "$REPO_DIR/system/lightdm/Decalius-Blood/gtk-3.0/gtk.css" /usr/share/themes/Decalius-Blood/gtk-3.0/gtk.css
install -Dm644 "$REPO_DIR/system/lightdm/lightdm-gtk-greeter.conf" /etc/lightdm/lightdm-gtk-greeter.conf
install -Dm644 "$REPO_DIR/system/lightdm/50-decalius.conf" /etc/lightdm/lightdm.conf.d/50-decalius.conf

echo "Done! Log out or reboot to see the Decalius login screen."
