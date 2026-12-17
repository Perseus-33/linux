#!/usr/bin/env bash
set -euo pipefail

# One-shot ThinkPad T480 hardware setup (run with sudo):
#   1. TLP config with USB_EXCLUDE_AUDIO=1 (for Jcally JM6 Pro DAC)
#   2. thinkfan + thinkpad_acpi fan_control=1 (quiet fan curve)
#   3. throttled (fixes T480 BIOS power/thermal throttling)
#   4. X11 libinput config for Touchpad + TrackPoint

if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  echo "Run with sudo: sudo $0"
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> [1/4] Installing TLP T480 config..."
install -Dm644 "$REPO_DIR/system/tlp/01-t480.conf" /etc/tlp.d/01-t480.conf
tlp start || true

echo "==> [2/4] Installing thinkfan & quiet fan curve..."
apt-get update -qq
apt-get install -y thinkfan git build-essential python3-dev libdbus-glib-1-dev libgirepository1.0-dev libcairo2-dev python3-venv python3-wheel python3-dbus python3-gi
install -Dm644 "$REPO_DIR/system/modprobe/thinkpad_acpi.conf" /etc/modprobe.d/thinkpad_acpi.conf
install -Dm644 "$REPO_DIR/system/thinkfan/thinkfan.yaml" /etc/thinkfan.yaml
modprobe -r thinkpad_acpi 2>/dev/null || true
modprobe thinkpad_acpi fan_control=1 || true
systemctl enable --now thinkfan.service || true

echo "==> [3/4] Installing throttled (T480 thermal/power limit fix)..."
if [[ ! -d /opt/throttled ]]; then
  git clone --depth=1 https://github.com/erpalma/throttled.git /opt/throttled
fi
(cd /opt/throttled && ./install.sh)
install -Dm644 "$REPO_DIR/system/throttled/throttled.conf" /etc/throttled.conf
systemctl restart throttled.service

echo "==> [4/4] Installing X11 Touchpad & TrackPoint config..."
install -Dm644 "$REPO_DIR/system/xorg/30-touchpad-trackpoint.conf" /etc/X11/xorg.conf.d/30-touchpad-trackpoint.conf

echo ""
echo "Done! Reboot (or log out/in for X11 TrackPoint/Touchpad) to apply everything cleanly."
