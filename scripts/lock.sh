#!/usr/bin/env bash
set -euo pipefail

# Minimal pure-black Decalius lock screen via i3lock
LOCK_IMG="$HOME/projects/linux/desktop/wallpapers/decalius-lock.png"

if command -v i3lock >/dev/null 2>&1; then
  if [[ -f "$LOCK_IMG" ]]; then
    exec i3lock -c 000000 -i "$LOCK_IMG" -e -f
  else
    exec i3lock -c 000000 -e -f
  fi
else
  exec xflock4
fi
