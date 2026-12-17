#!/usr/bin/env bash
set -euo pipefail

# Build & install i3lock-color on Debian 13 (replaces stock i3lock with --bar-indicator support)
if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  echo "Run with sudo: sudo $0"
  exit 1
fi

apt-get update -qq
apt-get install -y autoconf gcc make pkg-config libpam0g-dev libcairo2-dev libfontconfig1-dev \
  libxcb-composite0-dev libev-dev libx11-xcb-dev libxcb-xkb-dev libxcb-xinerama0-dev \
  libxcb-randr0-dev libxcb-image0-dev libxcb-util0-dev libxcb-xrm-dev libxkbcommon-dev \
  libxkbcommon-x11-dev libjpeg-dev libgif-dev git

BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT

git clone --depth=1 https://github.com/Raymo111/i3lock-color.git "$BUILD_DIR/i3lock-color"
cd "$BUILD_DIR/i3lock-color"
./install-i3lock-color.sh

echo "Done! Press Super+Shift+X to test the top-right monochrome lock box."
