# ThinkPad T480 Cheatsheet (XFCE + i3 + Kitty)

`Super` = Windows key.

## 1. Desktop Windows & Workspaces (`i3` + `XFCE`)

| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` or `Super + t` | Open Kitty terminal |
| `Super + d` or `Super + Space` | Open Rofi app launcher |
| `Super + Tab` | Jump to any open window (`Rofi` switcher) |
| `Super + q` | Close focused window |
| `Super + e` / `Super + b` | Open Thunar files / Web browser |
| `Super + h/j/k/l` or `Super + Arrows` | Move focus left / down / up / right |
| `Super + Shift + h/j/k/l` (or Arrows) | Move window left / down / up / right |
| `Super + Ctrl + h/j/k/l` (or Arrows) | Resize focused window directly |
| `Super + f` | Toggle fullscreen |
| `Super + v` or `Super + Shift + Space` | Toggle floating |
| `Super + s` / `Super + w` | Toggle split layout / tabbed layout |
| `Super + 1..9` | Switch to workspace 1..9 |
| `Super + Shift + 1..9` | Move window to workspace 1..9 |
| `Super + Alt + 1..9` | Move window AND follow to workspace 1..9 |
| `Super + \`` (grave) | Jump back to previous workspace |
| `Super + [` / `Super + ]` | Previous / Next workspace |
| `Super + Shift + -` / `Super + -` | Hide window to scratchpad / Toggle scratchpad |
| `Print` / `Shift + Print` | Region screenshot / Fullscreen screenshot |
| `Super + Shift + x` | Lock screen (`xflock4`) |
| `Super + Escape` | XFCE logout / power dialog |
| `Super + Shift + c` / `Super + Shift + r` | Reload i3 config / Restart i3 in place |

## 2. Multi-Terminal Workflow (`Kitty`)

| Shortcut | Action |
| :--- | :--- |
| `Ctrl + Shift + d` | Split pane vertically (side-by-side, same folder) |
| `Ctrl + Shift + e` | Split pane horizontally (top/bottom, same folder) |
| `Alt + h/j/k/l` or `Alt + Arrows` | Jump focus between terminal panes |
| `Ctrl + Shift + Alt + h/j/k/l` | Move/swap panes inside the window |
| `Ctrl + Shift + z` | Zoom current pane fullscreen (press again to unzoom) |
| `Ctrl + Shift + r` | Interactive pane resize (`+` / `-` / arrows, `Esc` to exit) |
| `Ctrl + Shift + w` | Close active pane |
| `Ctrl + Shift + t` | Open new tab (same folder) |
| `Alt + 1..9` | Jump to tab 1..9 |
| `Ctrl + Shift + Right/Left` | Next / Previous tab |

## 3. XFCE Panel Tip
Right-click the top XFCE panel -> **Panel -> Add New Items -> Workspace Switcher** (if not already visible) so workspaces `1–9` show cleanly in your top bar.
