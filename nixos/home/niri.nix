{
  config,
  pkgs,
  ...
}: let
  wallpaper = ../assets/decalius.jpg;
  swaylockCmd = "${pkgs.swaylock}/bin/swaylock -f";
  threeTerms = pkgs.writeShellScript "niri-three-terms" ''
    ALACRITTY="${pkgs.alacritty}/bin/alacritty"
    FOOT="${pkgs.foot}/bin/foot"
    RMPC="${pkgs.rmpc}/bin/rmpc"
    JQ="${pkgs.jq}/bin/jq"
    NIRI="niri"

    wait_new() {
      local before="$1"
      for _ in $(seq 1 50); do
        local nid
        nid="$($NIRI msg -j windows | $JQ -r --argjson before "$before" '
          map(.id) | map(select(. as $id | $before | index($id) | not)) | .[0] // empty
        ')"
        if [ -n "$nid" ]; then
          printf '%s' "$nid"
          return 0
        fi
        sleep 0.05
      done
      return 1
    }

    before="$($NIRI msg -j windows | $JQ -c 'map(.id)')"
    $ALACRITTY >/dev/null 2>&1 &
    w1="$(wait_new "$before")" || exit 1

    before="$($NIRI msg -j windows | $JQ -c 'map(.id)')"
    $ALACRITTY >/dev/null 2>&1 &
    w2="$(wait_new "$before")" || exit 1

    before="$($NIRI msg -j windows | $JQ -c 'map(.id)')"
    $FOOT $RMPC >/dev/null 2>&1 &
    w3="$(wait_new "$before")" || exit 1

    # Stack rmpc underneath the top-right terminal, then focus left
    $NIRI msg action focus-window --id "$w3" >/dev/null
    $NIRI msg action consume-or-expel-window-left >/dev/null
    $NIRI msg action focus-window --id "$w1" >/dev/null
  '';
in {
  programs.niri.settings = {
    prefer-no-csd = true;
    hotkey-overlay.skip-at-startup = true;

    screenshot-path = "~/Pictures/Screenshots/screenshot-%Y-%m-%d-%H-%M-%S.png";

    input = {
      keyboard = {
        xkb = {
          layout = "us";
        };
        repeat-delay = 250;
        repeat-rate = 40;
      };

      touchpad = {
        tap = true;
        dwt = true;
        natural-scroll = false;
      };

      focus-follows-mouse.enable = true;
    };

    layout = {
      gaps = 4;
      center-focused-column = "never";

      preset-column-widths = [
        {proportion = 1.0 / 3.0;}
        {proportion = 0.5;}
        {proportion = 2.0 / 3.0;}
      ];

      default-column-width = {proportion = 0.5;};

      focus-ring.enable = false;

      border = {
        enable = true;
        width = 1;
        active.color = "#ffffff";
        inactive.color = "#2a2a2a";
        urgent.color = "#7a0000";
      };

      shadow.enable = false;
    };

    window-rules = [
      {
        geometry-corner-radius = {
          bottom-left = 0.0;
          bottom-right = 0.0;
          top-left = 0.0;
          top-right = 0.0;
        };
        clip-to-geometry = true;
      }
      {
        matches = [
          {app-id = "^pavucontrol$";}
          {app-id = "^org\\.pulseaudio\\.pavucontrol$";}
        ];
        open-floating = true;
      }
    ];

    spawn-at-startup = [
      {
        command = [
          "${pkgs.swaybg}/bin/swaybg"
          "-i"
          "${wallpaper}"
          "-m"
          "fill"
        ];
      }
      {
        command = ["${pkgs.waybar}/bin/waybar"];
      }
      {
        command = ["${pkgs.mako}/bin/mako"];
      }
      {
        command = [
          "${pkgs.swayidle}/bin/swayidle"
          "-w"
          "timeout"
          "300"
          swaylockCmd
          "timeout"
          "600"
          "niri msg action power-off-monitors"
          "resume"
          "niri msg action power-on-monitors"
          "before-sleep"
          swaylockCmd
        ];
      }
    ];

    binds = with config.lib.niri.actions; {
      # Core apps & launcher (preserving i3 muscle memory)
      "Mod+Return".action = spawn "${pkgs.alacritty}/bin/alacritty";
      "Mod+Shift+Return".action = spawn "${threeTerms}";
      "Mod+T".action = spawn "${pkgs.alacritty}/bin/alacritty";
      "Mod+D".action = spawn "${pkgs.fuzzel}/bin/fuzzel";
      "Mod+Space".action = spawn "${pkgs.fuzzel}/bin/fuzzel";
      "Mod+O".action = spawn "${pkgs.alacritty}/bin/alacritty" "-e" "${pkgs.yazi}/bin/yazi";
      "Mod+B".action = spawn "${pkgs.librewolf}/bin/librewolf";
      "Mod+Q".action = close-window;

      # Directional focus (Vim + Arrows)
      "Mod+H".action = focus-column-left;
      "Mod+J".action = focus-window-down;
      "Mod+K".action = focus-window-up;
      "Mod+L".action = focus-column-right;

      "Mod+Left".action = focus-column-left;
      "Mod+Down".action = focus-window-down;
      "Mod+Up".action = focus-window-up;
      "Mod+Right".action = focus-column-right;

      # Move columns / windows
      "Mod+Shift+H".action = move-column-left;
      "Mod+Shift+J".action = move-window-down;
      "Mod+Shift+K".action = move-window-up;
      "Mod+Shift+L".action = move-column-right;

      "Mod+Shift+Left".action = move-column-left;
      "Mod+Shift+Down".action = move-window-down;
      "Mod+Shift+Up".action = move-window-up;
      "Mod+Shift+Right".action = move-column-right;

      # Resize
      "Mod+Ctrl+H".action = set-column-width "-5%";
      "Mod+Ctrl+L".action = set-column-width "+5%";
      "Mod+Ctrl+J".action = set-window-height "+5%";
      "Mod+Ctrl+K".action = set-window-height "-5%";
      "Mod+R".action = switch-preset-column-width;

      # Column / window layouts
      "Mod+F".action = maximize-window-to-edges;
      "Mod+Shift+F".action = fullscreen-window;
      "Mod+M".action = maximize-column;
      "Mod+V".action = toggle-window-floating;
      "Mod+Shift+Space".action = toggle-window-floating;
      "Mod+W".action = toggle-column-tabbed-display;
      "Mod+E".action = toggle-overview;
      "Mod+BracketLeft".action = consume-or-expel-window-left;
      "Mod+BracketRight".action = consume-or-expel-window-right;

      # Workspaces 1-9
      "Mod+1".action = focus-workspace 1;
      "Mod+2".action = focus-workspace 2;
      "Mod+3".action = focus-workspace 3;
      "Mod+4".action = focus-workspace 4;
      "Mod+5".action = focus-workspace 5;
      "Mod+6".action = focus-workspace 6;
      "Mod+7".action = focus-workspace 7;
      "Mod+8".action = focus-workspace 8;
      "Mod+9".action = focus-workspace 9;

      "Mod+Shift+1".action.move-column-to-workspace = 1;
      "Mod+Shift+2".action.move-column-to-workspace = 2;
      "Mod+Shift+3".action.move-column-to-workspace = 3;
      "Mod+Shift+4".action.move-column-to-workspace = 4;
      "Mod+Shift+5".action.move-column-to-workspace = 5;
      "Mod+Shift+6".action.move-column-to-workspace = 6;
      "Mod+Shift+7".action.move-column-to-workspace = 7;
      "Mod+Shift+8".action.move-column-to-workspace = 8;
      "Mod+Shift+9".action.move-column-to-workspace = 9;

      "Mod+Tab".action = focus-workspace-previous;

      # Screenshots (Niri native)
      "Print".action.screenshot = [];
      "Shift+Print".action.screenshot-screen = [];
      "Alt+Print".action.screenshot-window = [];

      # Lock & session
      "Mod+Shift+X".action = spawn "${pkgs.swaylock}/bin/swaylock";
      "Mod+Shift+E".action = quit;

      # Audio & brightness keys
      "XF86AudioRaiseVolume" = {
        allow-when-locked = true;
        action = spawn "${pkgs.wireplumber}/bin/wpctl" "set-volume" "-l" "1.0" "@DEFAULT_AUDIO_SINK@" "5%+";
      };
      "XF86AudioLowerVolume" = {
        allow-when-locked = true;
        action = spawn "${pkgs.wireplumber}/bin/wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%-";
      };
      "XF86AudioMute" = {
        allow-when-locked = true;
        action = spawn "${pkgs.wireplumber}/bin/wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle";
      };
      "XF86MonBrightnessUp" = {
        allow-when-locked = true;
        action = spawn "${pkgs.brightnessctl}/bin/brightnessctl" "set" "5%+";
      };
      "XF86MonBrightnessDown" = {
        allow-when-locked = true;
        action = spawn "${pkgs.brightnessctl}/bin/brightnessctl" "set" "5%-";
      };
    };
  };
}
