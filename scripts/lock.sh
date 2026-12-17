#!/usr/bin/env bash
set -euo pipefail

# Pure-black Decalius lock screen with a blood-red password box in the top-right
LOCK_IMG="$HOME/projects/linux/desktop/wallpapers/decalius-lock.png"
IMG_ARGS=()
if [[ -f "$LOCK_IMG" ]]; then
  IMG_ARGS=(-i "$LOCK_IMG")
fi

if command -v i3lock >/dev/null 2>&1; then
  if i3lock --version 2>&1 | grep -qi "Raymond Li"; then
    exec i3lock \
      -c 000000 "${IMG_ARGS[@]}" -e \
      --indicator \
      --bar-indicator \
      --bar-pos="w-220:32" \
      --bar-direction=1 \
      --bar-total-width=220 \
      --bar-base-width=28 \
      --bar-max-height=28 \
      --bar-periodic-step=14 \
      --bar-step=14 \
      --bar-color=3b0000ff \
      --keyhl-color=7a0000ff \
      --bshl-color=1a0000ff \
      --ringver-color=5c0000ff \
      --ringwrong-color=990000ff \
      --verif-color=e0e0e0ff \
      --wrong-color=cc2222ff \
      --verif-text="..." \
      --wrong-text="wrong" \
      --noinput-text="" \
      --lock-text="" \
      --lockfailed-text="fail" \
      --verif-font="JetBrains Mono" \
      --wrong-font="JetBrains Mono" \
      --verif-size=12 \
      --wrong-size=12
  else
    exec i3lock -c 000000 "${IMG_ARGS[@]}" -e -u
  fi
else
  exec xflock4
fi
