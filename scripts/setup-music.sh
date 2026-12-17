#!/usr/bin/env bash
# Sets up a per-user MPD (lossless FLAC) + rmpc on Debian 13.
set -e

sudo apt install -y mpd cava curl
# Use a per-user MPD instead of the system-wide one
sudo systemctl disable --now mpd.service mpd.socket 2>/dev/null || true

mkdir -p ~/.config/mpd/playlists ~/.local/state/mpd ~/.local/bin
REPO="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p ~/.config/rmpc
cp "$REPO/dotfiles/music/mpd.conf" ~/.config/mpd/mpd.conf
cp "$REPO/dotfiles/music/rmpc-config.ron" ~/.config/rmpc/config.ron

systemctl --user enable --now mpd.service 2>/dev/null || (mpd ~/.config/mpd/mpd.conf)

# rmpc: latest prebuilt binary (x86_64 linux)
cd /tmp
URL=$(curl -s https://api.github.com/repos/mierak/rmpc/releases/latest | grep browser_download_url | grep -i 'x86_64-unknown-linux-gnu.tar.gz"' | head -n1 | cut -d'"' -f4)
curl -L "$URL" -o rmpc.tar.gz
tar xzf rmpc.tar.gz
install -m755 rmpc ~/.local/bin/rmpc

echo "Done. Make sure ~/.local/bin is on PATH, then run: rmpc"
