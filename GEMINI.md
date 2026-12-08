# Debian Linux Desktop Setup Workspace (`~/projects/linux`)

This workspace is dedicated to the user's Debian Linux desktop setup, system configurations, dotfiles, and programming environment setups.

## Organization Rules
- Organize every topic or setup area into its own clean subfolder (for example: `dotfiles/`, `packages/`, `scripts/`, `editors/`, `window-manager/`, etc.) as the user chooses them.
- Never store private keys, passwords, tokens, or `.env` secrets inside tracked files.
- Keep `README.md` updated whenever new subfolders or major setups are added.

## GitHub Sync Rule
- After completing any edits or adding new configuration files in this repository, always summarize the changed files and ask the user: **"Do you want to update those changes to the file on GitHub?"**
- Never push to GitHub automatically without explicit confirmation.
