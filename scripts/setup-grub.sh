#!/bin/bash
# Black & white GRUB with Decalius background. Run with sudo. Timeout kept at 5s.
set -e
D=$(cd "$(dirname "$0")/.." && pwd)
install -m 644 "$D/desktop/wallpapers/decalius-grub.jpg" /boot/grub/decalius.jpg
cp -n /etc/default/grub /etc/default/grub.bak
sed -i '/^GRUB_THEME=/d;/^GRUB_BACKGROUND=/d;/^GRUB_COLOR_/d;/^GRUB_TIMEOUT=/d' /etc/default/grub
cat >> /etc/default/grub <<'EOG'
GRUB_TIMEOUT=5
GRUB_BACKGROUND="/boot/grub/decalius.jpg"
GRUB_COLOR_NORMAL="white/black"
GRUB_COLOR_HIGHLIGHT="black/white"
EOG
[ -f /etc/default/grub.d/99-tokyo-minimal.cfg ] && mv /etc/default/grub.d/99-tokyo-minimal.cfg /etc/default/grub.d/99-tokyo-minimal.cfg.disabled
update-grub
