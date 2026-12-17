#!/usr/bin/env bash
set -euo pipefail

# Minimal pure-black Decalius lock screen.
# Uses i3lock-color (tiny monochrome bar/box in top-right) if installed,
# otherwise falls back to plain i3lock with the center circle hidden (-u).
LOCK_IMG="$HOME/projects/linux/desktop/wallpapers/decalius-lock.png"
IMG_ARGS=()
if [[ -f "$LOCK_IMG" ]]; then
  IMG_ARGS=(-i "$LOCK_IMG")
fi

if command -v i3lock >/dev/null 2>&1; then
  if i3lock --help 2>&1 | grep -q -- '--bar-indicator'; then
    exec i3lock \
      -c 000000 "${IMG_ARGS[@]}" -e \
      --bar-indicator \
      --bar-pos="w-240:24" \
      --bar-direction=1 \
      --bar-total-width=216 \
      --bar-base-width=24 \
      --bar-max-height=24 \
      --bar-periodic-step=12 \
      --bar-step=12 \
      --bar-color=000000ff \
      --keyhl-color=ffffffff \
      --bshl-color=666666ff \
      --ringver-color=ffffffaa \
      --ringwrong-color=888888ff \
      --verif-color=ffffffff \
      --wrong-color=ffffffff \
      --verif-text="..." \
      --wrong-text="no" \
      --noinput-text="" \
      --lock-text="" \
      --lockfailed-text="fail" \
      --verif-font="JetBrains Mono" \
      --wrong-font="JetBrains Mono" \
      --verif-size=11 \
      --wrong-size=11
  else
    # Hide the center circle completely on stock i3lock
    exec i3lock -c 000000 "${IMG_ARGS[@]}" -e -u
  fi
else
  exec xflock4
fi
