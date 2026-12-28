# NixOS ThinkPad T480 — Niri Monochrome Setup

Minimal, bloat-free **NixOS (Flakes + Home Manager)** configuration for a **Lenovo ThinkPad T480** (`i5-8350U`, Intel UHD 620, dual battery) running **Niri** on Wayland with a pure `#000000` black & white Decalius aesthetic.

## Stack
- **Compositor & Display:** Niri (`niri-flake` + `pkgs.niri`), `greetd` + `tuigreet`, `waybar` (with MPD), `fuzzel`, `mako`, `swaybg`, `swaylock` + `swayidle`, `wl-clipboard`, `xwayland-satellite`
- **Terminals:** Alacritty (primary) + `foot` (Sixel album art for `rmpc`)
- **CLI & Browser:** monochrome bash git prompt, `btop` (`tokyo-black`), `fastfetch`, `yazi`, `librewolf` (`user.js` + `userChrome.css` + `userContent.css`)
- **Audiophile Audio:** PipeWire (`44.1–384 kHz` dynamic clock, `resample.quality = 10`) + WirePlumber rule for **Jcally JM6 Pro (`CX31993+MAX97220`)** (`S32LE`, zero idle suspend) + `mpd` + `rmpc` (monochrome theme)
- **ThinkPad T480 Hardware:** `tlp` (dual battery thresholds: `BAT0` 75–80%, `BAT1` 80–85%, USB audio excluded from autosuspend), `thinkfan` (`thinkpad_acpi fan_control=1`), `throttled`, Intel VA-API (`intel-media-driver`), `zswap` (`zstd` + shrinker), `fstrim`

## Structure

```text
nixos/
├── flake.nix                  # Flake inputs (nixpkgs-unstable, home-manager, niri-flake)
├── flake.lock                 # Pinned input revisions
├── configuration.nix          # Core system, PipeWire/WirePlumber audiophile config, greetd, fonts
├── hardware-configuration.nix # Hardware & filesystems
├── t480.nix                   # ThinkPad T480 power, thermals, fan curve, VA-API, zswap
├── home/
│   ├── default.nix            # Home Manager entry point & session variables
│   ├── niri.nix               # Niri layout, borders, startup apps, keybinds
│   ├── wayland.nix            # Alacritty, foot, Waybar, Fuzzel, Mako, Swaylock
│   ├── cli.nix                # Bash prompt & aliases, btop, fastfetch, yazi
│   ├── music.nix              # MPD + rmpc
│   └── librewolf.nix          # LibreWolf prefs & monochrome userChrome/userContent
└── assets/
    ├── decalius.jpg           # Wallpaper
    ├── decalius-lock.png      # Lock screen image
    ├── rmpc-config.ron        # rmpc 0.11.0 config
    └── rmpc-monochrome.ron    # Pure B&W rmpc theme
```

## Key Shortcuts (Niri)
- `Super + Enter` / `Super + T` — Alacritty
- `Super + Shift + Enter` — 3-terminal layout (empty left, empty top-right, `rmpc` in `foot` bottom-right)
- `Super + D` / `Super + Space` — Fuzzel launcher
- `Super + O` — Yazi file manager
- `Super + E` — Niri overview
- `Super + B` — LibreWolf
- `Super + Q` — Close window
- `Super + F` / `Super + Shift + F` — Maximize to edges / True fullscreen
- `Super + H/J/K/L` (or Arrows) — Focus · `Super + Shift + H/J/K/L` — Move
- `Super + 1..9` — Workspaces · `Super + Shift + 1..9` — Move column to workspace
- `Super + Shift + X` — Lock screen (`swaylock`) · `Print` — Screenshot

## Apply

```bash
sudo cp -r nixos/* /etc/nixos/
sudo nixos-rebuild switch --flake /etc/nixos#nixos
```
