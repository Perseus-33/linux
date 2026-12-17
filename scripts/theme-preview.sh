#!/usr/bin/env bash
# Live-preview terminal colour themes in the current terminal (OSC escapes, nothing is saved).
# Enter = next theme, q = quit. Colours reset on exit.
themes=(
"Gruvbox|282828|ebdbb2|282828 cc241d 98971a d79921 458588 b16286 689d6a a89984 928374 fb4934 b8bb26 fabd2f 83a598 d3869b 8ec07c ebdbb2"
"Catppuccin Mocha|1e1e2e|cdd6f4|45475a f38ba8 a6e3a1 f9e2af 89b4fa f5c2e7 94e2d5 bac2de 585b70 f38ba8 a6e3a1 f9e2af 89b4fa f5c2e7 94e2d5 a6adc8"
"Dracula|282a36|f8f8f2|21222c ff5555 50fa7b f1fa8c bd93f9 ff79c6 8be9fd f8f8f2 6272a4 ff6e6e 69ff94 ffffa5 d6acff ff92df a4ffff ffffff"
"Nord|2e3440|d8dee9|3b4252 bf616a a3be8c ebcb8b 81a1c1 b48ead 88c0d0 e5e9f0 4c566a bf616a a3be8c ebcb8b 81a1c1 b48ead 8fbcbb eceff4"
"Rose Pine|191724|e0def4|26233a eb6f92 31748f f6c177 9ccfd8 c4a7e7 ebbcba e0def4 6e6a86 eb6f92 31748f f6c177 9ccfd8 c4a7e7 ebbcba e0def4"
"Kanagawa|1f1f28|dcd7ba|090618 c34043 76946a c0a36e 7e9cd8 957fb8 6a9589 c8c093 727169 e82424 98bb6c e6c384 7fb4ca 938aa9 7aa89f dcd7ba"
"Retro green|000000|33ff33|000000 ff3333 33ff33 ffb000 3333ff ff33ff 33ffff 33ff33 555555 ff5555 55ff55 ffcc33 5555ff ff55ff 55ffff 99ff99"
)
reset() { printf '\e]104\a\e]110\a\e]111\a\e]112\a'; }
trap reset EXIT
for t in "${themes[@]}"; do
  IFS='|' read -r name bg fg pal <<<"$t"
  printf '\e]11;#%s\a\e]10;#%s\a\e]12;#%s\a' "$bg" "$fg" "$fg"
  i=0; for c in $pal; do printf '\e]4;%d;#%s\a' $i "$c"; i=$((i+1)); done
  clear
  echo "== $name =="
  for i in 0 1 2 3 4 5 6 7; do printf '\e[4%dm  \e[0m' $i; done; echo
  for i in 0 1 2 3 4 5 6 7; do printf '\e[10%dm  \e[0m' $i; done; echo
  echo -e "\e[31mred \e[32mgreen \e[33myellow \e[34mblue \e[35mmagenta \e[36mcyan\e[0m"
  ls --color=always ~ | head -8
  echo; echo "Enter = next, q = quit"
  read -r k; [[ $k == q ]] && break
done
