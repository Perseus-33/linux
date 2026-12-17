#!/bin/bash
# i3status wrapper: prepends MPD now-playing (from rmpc)
i3status -c $HOME/.config/i3status/config | while IFS= read -r line; do
  f=$(rmpc song 2>/dev/null | grep -oP '"file":"\K[^"]+')
  if [ -n "$f" ]; then f=${f##*/}; echo "♪ ${f%.*} | $line"; else echo "$line"; fi
done
