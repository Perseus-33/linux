#!/usr/bin/env bash
set -euo pipefail

# Open the 3-Kitty boot workspace on Workspace 1:
#   Top-left:    fastfetch (classic minimal) + interactive shell
#   Bottom-left: btop (pure-black Tokyo Night live system/thermal/battery monitor)
#   Right (big): Antigravity CLI (agy)

LAYOUT_FILE="$HOME/.config/i3/workspace-1-layout.json"
FORCE=false
if [[ "${1:-}" == "--force" ]]; then
  FORCE=true
fi

# Give i3 IPC a moment to settle on login
sleep 0.5

# Skip if any of the boot panes are already open (unless --force)
if [[ "$FORCE" == false ]] && i3-msg -t get_tree 2>/dev/null | grep -q '"instance":"boot-agy"'; then
  exit 0
fi

if [[ ! -f "$LAYOUT_FILE" ]]; then
  exit 1
fi

i3-msg "workspace number 1; layout splith; append_layout $LAYOUT_FILE" >/dev/null

# Top-left: classic minimal fastfetch + interactive bash
kitty --class kitty --name boot-fastfetch --title "System" \
  bash -lc 'fastfetch; exec bash -i' >/dev/null 2>&1 &

# Bottom-left: live ThinkPad system/thermal/battery monitor (drops to shell on quit)
kitty --class kitty --name boot-btop --title "Monitor" \
  bash -lc 'if command -v btop >/dev/null 2>&1; then btop; else htop; fi; exec bash -i' >/dev/null 2>&1 &

# Right (big): Antigravity CLI
kitty --class kitty --name boot-agy --title "Antigravity" \
  bash -lc 'export PATH="$HOME/.local/bin:$PATH"; if command -v agy >/dev/null 2>&1; then agy; else echo "agy not found in PATH"; fi; exec bash -i' >/dev/null 2>&1 &

# Focus the Antigravity pane once windows map
sleep 1.0
i3-msg '[instance="^boot-agy$"] focus' >/dev/null 2>&1 || true
