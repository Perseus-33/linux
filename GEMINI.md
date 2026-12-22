# NixOS ThinkPad T480 Setup Workspace (`~/projects/linux`)

This workspace tracks the user's NixOS (Flakes + Home Manager) configuration for the Lenovo ThinkPad T480.

## Folder Routing Rules
Place every file inside its matching folder:
- `nixos/` — Core NixOS flake (`flake.nix`, `flake.lock`, `configuration.nix`, `hardware-configuration.nix`, `t480.nix`).
- `nixos/home/` — Home Manager modules (`default.nix`, `niri.nix`, `wayland.nix`, `cli.nix`, `music.nix`, `librewolf.nix`).
- `nixos/assets/` — Wallpapers and static app configs (`decalius.jpg`, `decalius-lock.png`, `rmpc-config.ron`, `rmpc-monochrome.ron`).

## Safety & Hygiene Rules
- Never store private keys, passwords, tokens, or `.env` secrets inside tracked files.
- Keep `README.md` updated whenever modules or major setups change.

## GitHub Sync Rule
- After completing any edits or adding new configuration files in this repository, always summarize the changed files and ask the user: **"Do you want to update those changes to the file on GitHub?"**
- Never push to GitHub automatically without explicit confirmation.
