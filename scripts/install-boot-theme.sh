#!/usr/bin/env bash
set -euo pipefail

# Install (or restore) the Tokyo Minimal GRUB2 boot menu & Plymouth boot/shutdown splash.
# Usage:
#   sudo ./scripts/install-boot-theme.sh            # install GRUB + Plymouth themes
#   sudo ./scripts/install-boot-theme.sh --restore  # revert to stock Debian GRUB + Plymouth

if [[ $EUID -ne 0 ]]; then
  exec sudo "$0" "$@"
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GRUB_SRC="$REPO_ROOT/desktop/grub/tokyo-minimal"
GRUB_DST="/boot/grub/themes/tokyo-minimal"
GRUB_DROPIN="/etc/default/grub.d/99-tokyo-minimal.cfg"

PLY_SRC="$REPO_ROOT/desktop/plymouth/tokyo-minimal"
PLY_DST="/usr/share/plymouth/themes/tokyo-minimal"

if [[ "${1:-}" == "--restore" ]]; then
  echo "==> Restoring stock Debian GRUB and Plymouth settings..."
  rm -f "$GRUB_DROPIN"
  rm -rf "$GRUB_DST" "$PLY_DST"
  /usr/sbin/plymouth-set-default-theme -R debian-theme || /usr/sbin/plymouth-set-default-theme -R details || true
  /usr/sbin/update-grub
  echo "==> Stock boot and shutdown screens restored."
  exit 0
fi

echo "==> Installing Tokyo Minimal GRUB theme to $GRUB_DST..."
mkdir -p "$GRUB_DST"
cp "$GRUB_SRC/theme.txt" "$GRUB_DST/theme.txt"

# Compile JetBrains Mono PF2 fonts for GRUB
FONT_REG="/usr/share/fonts/truetype/jetbrains-mono/JetBrainsMono-Regular.ttf"
FONT_BOLD="/usr/share/fonts/truetype/jetbrains-mono/JetBrainsMono-Bold.ttf"
[[ -f "$FONT_REG" ]] || FONT_REG="$(find /usr/share/fonts -iname 'JetBrainsMono*Regular.ttf' | head -n 1)"
[[ -f "$FONT_BOLD" ]] || FONT_BOLD="$(find /usr/share/fonts -iname 'JetBrainsMono*Bold.ttf' | head -n 1)"

if [[ -n "$FONT_REG" && -f "$FONT_REG" ]]; then
  /usr/bin/grub-mkfont -s 14 -o "$GRUB_DST/jetbrains-mono-14.pf2" "$FONT_REG"
  /usr/bin/grub-mkfont -s 16 -o "$GRUB_DST/jetbrains-mono-16.pf2" "$FONT_REG"
fi
if [[ -n "$FONT_BOLD" && -f "$FONT_BOLD" ]]; then
  /usr/bin/grub-mkfont -s 16 -o "$GRUB_DST/jetbrains-mono-bold-16.pf2" "$FONT_BOLD"
  /usr/bin/grub-mkfont -s 20 -o "$GRUB_DST/jetbrains-mono-bold-20.pf2" "$FONT_BOLD"
fi

echo "==> Installing Tokyo Minimal Plymouth theme to $PLY_DST..."
mkdir -p "$PLY_DST"
cp "$PLY_SRC/tokyo-minimal.plymouth" "$PLY_DST/"
cp "$PLY_SRC/tokyo-minimal.script" "$PLY_DST/"

# Generate crisp minimal PNG assets for GRUB selection bar and Plymouth pulse dots (stdlib Python3 only)
python3 - "$GRUB_DST" "$PLY_DST" <<'PYEOF'
import math, os, struct, sys, zlib

grub_dst, ply_dst = sys.argv[1], sys.argv[2]

def write_png(path, width, height, rgba_rows):
    raw = b"".join(b"\x00" + row for row in rgba_rows)
    def chunk(tag, data):
        return struct.pack("!I", len(data)) + tag + data + struct.pack("!I", zlib.crc32(tag + data) & 0xFFFFFFFF)
    ihdr = struct.pack("!IIBBBBB", width, height, 8, 6, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")
    with open(path, "wb") as f:
        f.write(png)

def solid_rect(path, w, h, r, g, b, a=255):
    row = bytes([r, g, b, a]) * w
    write_png(path, w, h, [row] * h)

# GRUB selected item highlight: #1a1b26 fill with #7aa2f7 3px left accent
solid_rect(os.path.join(grub_dst, "select_c.png"), 4, 40, 0x1a, 0x1b, 0x26, 255)
solid_rect(os.path.join(grub_dst, "select_e.png"), 4, 40, 0x1a, 0x1b, 0x26, 255)
west_rows = []
for _ in range(40):
    west_rows.append(bytes([0x7a, 0xa2, 0xf7, 255]) * 3 + bytes([0x1a, 0x1b, 0x26, 255]) * 3)
write_png(os.path.join(grub_dst, "select_w.png"), 6, 40, west_rows)

# Plymouth anti-aliased circular dots (14x14)
def make_dot(path, r, g, b, radius=5.0, size=14):
    cx = (size - 1) / 2.0
    rows = []
    for y in range(size):
        row = bytearray()
        for x in range(size):
            d = math.hypot(x - cx, y - cx)
            if d <= radius - 0.6:
                a = 255
            elif d >= radius + 0.6:
                a = 0
            else:
                a = int(round(255 * (radius + 0.6 - d) / 1.2))
            row.extend([r, g, b, a])
        rows.append(bytes(row))
    write_png(path, size, size, rows)

make_dot(os.path.join(ply_dst, "dot_idle.png"),   0x24, 0x28, 0x3b, radius=4.2)
make_dot(os.path.join(ply_dst, "dot_active.png"), 0x7a, 0xa2, 0xf7, radius=4.8)
make_dot(os.path.join(ply_dst, "dot_glow.png"),   0x7d, 0xcf, 0xff, radius=5.3)
PYEOF

echo "==> Writing GRUB drop-in $GRUB_DROPIN..."
mkdir -p /etc/default/grub.d
cat > "$GRUB_DROPIN" <<'EOF'
# Tokyo Minimal Boot Theme (managed by ~/projects/linux/scripts/install-boot-theme.sh)
GRUB_TIMEOUT=5
GRUB_GFXMODE=1920x1080,auto
GRUB_GFXPAYLOAD_LINUX=keep
GRUB_THEME="/boot/grub/themes/tokyo-minimal/theme.txt"
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"
EOF

echo "==> Enabling Plymouth theme and rebuilding initramfs..."
/usr/sbin/plymouth-set-default-theme -R tokyo-minimal

echo "==> Updating GRUB configuration..."
/usr/sbin/update-grub

echo "==> Done! Boot menu (GRUB) and boot/shutdown splash (Plymouth) are now set to Tokyo Minimal."
