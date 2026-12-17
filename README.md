# Debian Linux Desktop Setup

Personal Debian 13 (Trixie) ThinkPad T480 desktop configuration, dotfiles, scripts, and programming environment setups.

## ThinkPad T480 XFCE + i3 Hybrid & Multi-Terminal Kitty Setup
Hyprland-inspired auto-tiling (`i3` + `autotiling`), gaps, instant directional focus (`Super + h/j/k/l` or Arrows), Rofi app/window switcher, lightweight Picom compositor, and multi-pane/tab Kitty terminal workflow while keeping the XFCE panel and ThinkPad hardware controls.

- **Install:** `~/projects/linux/scripts/install-i3-xfce.sh` (add `--live` to switch immediately without logging out)
- **Boot & Shutdown Themes (GRUB + Plymouth):** `sudo ~/projects/linux/scripts/install-boot-theme.sh` (`--restore` to revert)
- **Boot Workspace (3-Kitty Layout):** `~/projects/linux/scripts/boot-workspace.sh` (auto-runs on login: Fastfetch top-left, btop bottom-left, Antigravity right)
- **Rollback to stock XFCE:** `~/projects/linux/scripts/restore-xfwm4.sh`
- **Shortcuts Cheatsheet:** [`desktop/CHEATSHEET.md`](desktop/CHEATSHEET.md)

## Structure

- [`dotfiles/`](dotfiles/) — Shell & CLI configs ([`kitty/kitty.conf`](dotfiles/kitty/kitty.conf), [`fastfetch/config.jsonc`](dotfiles/fastfetch/config.jsonc), [`btop/btop.conf`](dotfiles/btop/btop.conf), [`music/`](dotfiles/music/) MPD + rmpc).
- [`desktop/`](desktop/) — Desktop WM, launcher, compositor, boot/shutdown themes, and cheatsheet ([`i3/config`](desktop/i3/config), [`i3/workspace-1-layout.json`](desktop/i3/workspace-1-layout.json), [`rofi/config.rasi`](desktop/rofi/config.rasi), [`picom/picom.conf`](desktop/picom/picom.conf), [`grub/tokyo-minimal/`](desktop/grub/tokyo-minimal/theme.txt), [`plymouth/tokyo-minimal/`](desktop/plymouth/tokyo-minimal/tokyo-minimal.script), [`CHEATSHEET.md`](desktop/CHEATSHEET.md)).
- [`editors/`](editors/) — Editor & IDE setups (Neovim, VS Code, etc.).
- [`packages/`](packages/) — Debian `apt` package lists ([`desktop-i3.txt`](packages/desktop-i3.txt)).
- [`scripts/`](scripts/) — Setup and rollback scripts ([`install-i3-xfce.sh`](scripts/install-i3-xfce.sh), [`install-boot-theme.sh`](scripts/install-boot-theme.sh), [`boot-workspace.sh`](scripts/boot-workspace.sh), [`restore-xfwm4.sh`](scripts/restore-xfwm4.sh), [`setup-music.sh`](scripts/setup-music.sh)).
- [`programming/`](programming/) — Programming toolchains, dev environment configs, and coding utilities.

## Black & White Desktop
- i3: 1px borders, small gaps, black/white colours, bottom->top i3bar with MPD now-playing (desktop/i3status, scripts/i3status-mpd.sh); XFCE panel is quit on login.
- LibreWolf: dark theme + tuned prefs (dotfiles/librewolf, symlink user.js and chrome/ into the profile).
- Wallpaper: desktop/wallpapers/decalius.jpg
