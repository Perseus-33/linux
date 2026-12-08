# Debian Linux Desktop Setup Workspace (`~/projects/linux`)

This workspace is dedicated to the user's Debian Linux desktop setup, system configurations, dotfiles, and programming environment setups.

## Folder Routing Rules
Place every file or sub-project inside its matching folder (or create a focused subfolder inside the appropriate category):
- `dotfiles/` — Shell & CLI configs (`.bashrc`, `.zshrc`, tmux, prompt, terminal).
- `desktop/` — Debian desktop environment / WM configs, themes, fonts, keybindings, display settings.
- `editors/` — Editor & IDE setups (Neovim, VS Code, etc.).
- `packages/` — Debian `apt` / Flatpak package lists and bootstrap install scripts.
- `scripts/` — Personal helper and automation scripts.
- `programming/` — Programming toolchains, dev environment configs, and coding utilities.

## Safety & Hygiene Rules
- Never store private keys, passwords, tokens, or `.env` secrets inside tracked files.
- Keep `README.md` updated whenever new subfolders or major setups are added.

## GitHub Sync Rule
- After completing any edits or adding new configuration files in this repository, always summarize the changed files and ask the user: **"Do you want to update those changes to the file on GitHub?"**
- Never push to GitHub automatically without explicit confirmation.
