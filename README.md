# Debian Linux Desktop Setup

Personal Debian 13 (Trixie) ThinkPad T480 desktop configuration, dotfiles, scripts, and programming environment setups.

## ThinkPad T480 XFCE + i3 Hybrid & Multi-Terminal Kitty Setup
Hyprland-inspired auto-tiling (`i3` + `autotiling`), gaps, instant directional focus (`Super + h/j/k/l` or Arrows), Rofi app/window switcher, lightweight Picom compositor, and multi-pane/tab Kitty terminal workflow while keeping the XFCE panel and ThinkPad hardware controls.

- **Install:** `~/projects/linux/scripts/install-i3-xfce.sh` (add `--live` to switch immediately without logging out)
- **Rollback to stock XFCE:** `~/projects/linux/scripts/restore-xfwm4.sh`
- **Shortcuts Cheatsheet:** [`desktop/CHEATSHEET.md`](desktop/CHEATSHEET.md)

## Structure

- [`dotfiles/`](dotfiles/) — Shell & CLI configs ([`kitty/kitty.conf`](dotfiles/kitty/kitty.conf)).
- [`desktop/`](desktop/) — Desktop WM, launcher, compositor, and cheatsheet ([`i3/config`](desktop/i3/config), [`rofi/config.rasi`](desktop/rofi/config.rasi), [`picom/picom.conf`](desktop/picom/picom.conf), [`CHEATSHEET.md`](desktop/CHEATSHEET.md)).
- [`editors/`](editors/) — Editor & IDE setups (Neovim, VS Code, etc.).
- [`packages/`](packages/) — Debian `apt` package lists ([`desktop-i3.txt`](packages/desktop-i3.txt)).
- [`scripts/`](scripts/) — Setup and rollback scripts ([`install-i3-xfce.sh`](scripts/install-i3-xfce.sh), [`restore-xfwm4.sh`](scripts/restore-xfwm4.sh)).
- [`programming/`](programming/) — Programming toolchains, dev environment configs, and coding utilities.
