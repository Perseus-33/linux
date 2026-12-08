#!/usr/bin/env bash
set -euo pipefail

# Roll back XFCE 4.20 from i3 to stock xfwm4 + xfdesktop.
# Usage:
#   ./scripts/restore-xfwm4.sh          # restore session settings for next login
#   ./scripts/restore-xfwm4.sh --live   # also switch back to xfwm4 right now

LIVE_SWITCH=false
if [[ "${1:-}" == "--live" ]]; then
  LIVE_SWITCH=true
fi

echo "==> Restoring XFCE 4.20 failsafe session to xfwm4 + xfdesktop..."
xfconf-query -c xfce4-session -p /sessions/Failsafe/Client0_Command -n -a -t string -s "xfwm4"
xfconf-query -c xfce4-session -p /sessions/Failsafe/Count -n -t int -s 5

if [[ -d "$HOME/.cache/sessions" ]]; then
  rm -rf "$HOME/.cache/sessions/"*
fi

if [[ "$LIVE_SWITCH" == true ]]; then
  echo "==> Switching live X11 window manager back to xfwm4..."
  pkill -x picom || true
  pkill -x autotiling || true
  i3-msg exit >/dev/null 2>&1 || pkill -x i3 || true
  sleep 0.5
  nohup xfwm4 >/dev/null 2>&1 &
  nohup xfdesktop >/dev/null 2>&1 &
  echo "    xfwm4 restored."
else
  echo "    Done. Log out and log back in (or run '$0 --live') to return to xfwm4."
fi
