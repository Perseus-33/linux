{pkgs, ...}: let
  lockImage = ../assets/decalius-lock.png;
in {
  home.packages = with pkgs; [
    swaybg
    swayidle
    wl-clipboard
  ];

  # ---------- Alacritty (Pure Black + Monochrome Palette) ----------
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = {
          x = 8;
          y = 8;
        };
        decorations = "none";
      };

      scrolling.history = 10000;

      font = {
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "JetBrainsMono Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "JetBrainsMono Nerd Font";
          style = "Italic";
        };
        size = 11.0;
      };

      selection.save_to_clipboard = true;

      colors = {
        draw_bold_text_with_bright_colors = true;
        primary = {
          background = "#000000";
          foreground = "#d0d0d0";
        };
        cursor = {
          text = "#000000";
          cursor = "#ffffff";
        };
        selection = {
          text = "#ffffff";
          background = "#3a3a3a";
        };
        normal = {
          black = "#000000";
          red = "#b0b0b0";
          green = "#c8c8c8";
          yellow = "#9a9a9a";
          blue = "#ffffff";
          magenta = "#808080";
          cyan = "#e0e0e0";
          white = "#a0a0a0";
        };
        bright = {
          black = "#555555";
          red = "#b0b0b0";
          green = "#c8c8c8";
          yellow = "#9a9a9a";
          blue = "#ffffff";
          magenta = "#808080";
          cyan = "#e0e0e0";
          white = "#ffffff";
        };
      };
    };
  };

  # ---------- Foot (Minimal Wayland Sixel Terminal for crisp rmpc album art) ----------
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        pad = "8x8";
      };
      colors = {
        background = "000000";
        foreground = "d0d0d0";
        regular0 = "000000";
        regular1 = "b0b0b0";
        regular2 = "c8c8c8";
        regular3 = "9a9a9a";
        regular4 = "ffffff";
        regular5 = "808080";
        regular6 = "e0e0e0";
        regular7 = "a0a0a0";
        bright0 = "555555";
        bright1 = "b0b0b0";
        bright2 = "c8c8c8";
        bright3 = "9a9a9a";
        bright4 = "ffffff";
        bright5 = "808080";
        bright6 = "e0e0e0";
        bright7 = "ffffff";
      };
    };
  };

  # ---------- Waybar (Pure B&W Top Bar + MPD) ----------
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 24;
        spacing = 0;

        modules-left = ["niri/workspaces"];
        modules-center = ["mpd"];
        modules-right = [
          "network"
          "wireplumber"
          "cpu"
          "memory"
          "battery"
          "clock"
        ];

        "niri/workspaces" = {
          format = "{index}";
        };

        mpd = {
          server = "127.0.0.1";
          port = 6600;
          format = "♪ {artist} - {title}";
          format-paused = "♪ [paused] {artist} - {title}";
          format-stopped = "";
          format-disconnected = "";
          max-length = 50;
          on-click = "${pkgs.mpc}/bin/mpc toggle";
          on-scroll-up = "${pkgs.mpc}/bin/mpc next";
          on-scroll-down = "${pkgs.mpc}/bin/mpc prev";
        };

        network = {
          format-wifi = "W: {essid}";
          format-ethernet = "E: {ifname}";
          format-disconnected = "W: down";
          tooltip-format = "{ifname}: {ipaddr}/{cidr}";
        };

        wireplumber = {
          format = "VOL {volume}%";
          format-muted = "MUTED";
          on-click = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        cpu = {
          interval = 2;
          format = "CPU {usage}%";
        };

        memory = {
          interval = 2;
          format = "RAM {used:0.1f}G";
        };

        battery = {
          interval = 10;
          states = {
            warning = 25;
            critical = 12;
          };
          format = "{status} {capacity}%";
          format-charging = "CHR {capacity}%";
          format-plugged = "FULL {capacity}%";
          format-discharging = "BAT {capacity}%";
        };

        clock = {
          format = "{:%a %d %b %H:%M}";
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 11px;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background-color: #000000;
        color: #d0d0d0;
        border-bottom: 1px solid #2a2a2a;
      }

      #workspaces button {
        padding: 0 8px;
        background-color: #000000;
        color: #777777;
      }

      #workspaces button.active {
        background-color: #ffffff;
        color: #000000;
        font-weight: bold;
      }

      #workspaces button.urgent {
        background-color: #7a0000;
        color: #ffffff;
      }

      #mpd {
        color: #ffffff;
        padding: 0 10px;
      }

      #mpd.paused {
        color: #888888;
      }

      #network,
      #wireplumber,
      #cpu,
      #memory,
      #battery,
      #clock {
        padding: 0 8px;
        color: #d0d0d0;
        border-left: 1px solid #333333;
      }

      #clock {
        color: #ffffff;
      }

      #battery.critical:not(.charging) {
        color: #ffffff;
        background-color: #7a0000;
      }

      #wireplumber.muted,
      #network.disconnected {
        color: #666666;
      }
    '';
  };

  # ---------- Fuzzel (Pure B&W Squared Launcher) ----------
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        prompt = "› ";
        icons-enabled = "no";
        lines = 8;
        width = 45;
        horizontal-pad = 14;
        vertical-pad = 12;
        inner-pad = 8;
      };
      border = {
        width = 1;
        radius = 0;
      };
      colors = {
        background = "000000ff";
        text = "ccccccff";
        prompt = "ffffffff";
        placeholder = "555555ff";
        input = "ffffffff";
        match = "ffffffff";
        selection = "ffffffff";
        selection-text = "000000ff";
        selection-match = "000000ff";
        border = "ffffffff";
      };
    };
  };

  # ---------- Mako (Pure B&W + Blood-Red Critical) ----------
  services.mako = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 9";
      anchor = "top-right";
      width = 300;
      height = 120;
      outer-margin = "32,10,10,10";
      margin = "4";
      padding = "10,12";
      border-size = 1;
      border-radius = 0;
      background-color = "#000000";
      text-color = "#ffffff";
      border-color = "#ffffff";
      progress-color = "over #333333";
      icons = false;
      default-timeout = 5000;
      "urgency=low" = {
        text-color = "#888888";
        border-color = "#444444";
        default-timeout = 4000;
      };
      "urgency=critical" = {
        border-color = "#7a0000";
        default-timeout = 0;
      };
    };
  };

  # ---------- Swaylock (Decalius Lock Screen + Blood-Red Accents) ----------
  programs.swaylock = {
    enable = true;
    settings = {
      color = "000000";
      image = "${lockImage}";
      scaling = "fill";
      ignore-empty-password = true;
      font = "JetBrainsMono Nerd Font";
      font-size = 12;
      indicator-radius = 48;
      indicator-thickness = 4;
      inside-color = "000000cc";
      inside-clear-color = "1a0000cc";
      inside-ver-color = "1a0000cc";
      inside-wrong-color = "3b0000cc";
      ring-color = "3b0000ff";
      ring-clear-color = "5c0000ff";
      ring-ver-color = "5c0000ff";
      ring-wrong-color = "990000ff";
      key-hl-color = "7a0000ff";
      bs-hl-color = "1a0000ff";
      line-color = "00000000";
      separator-color = "00000000";
      text-color = "e0e0e0ff";
      text-ver-color = "e0e0e0ff";
      text-wrong-color = "cc2222ff";
    };
  };
}
