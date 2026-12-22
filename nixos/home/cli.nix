{pkgs, ...}: {
  # ---------- Bash (Minimal Monochrome Prompt) ----------
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
    };
    initExtra = ''
      # Minimal monochrome bash prompt with git branch
      __monochrome_prompt() {
          local exit_code=$?
          local branch=""
          if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
              branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
              [ -n "$branch" ] && branch=" \[\033[38;5;244m\]($branch)\[\033[0m\]"
          fi

          local symbol="\[\033[97m\]\$\[\033[0m\]"
          if [ "$exit_code" -ne 0 ]; then
              symbol="\[\033[31m\]\$\[\033[0m\]"
          fi

          PS1="\[\033[1;97m\]\w\[\033[0m\]''${branch} ''${symbol} "
      }

      PROMPT_COMMAND="__monochrome_prompt"
    '';
  };

  # ---------- btop (tokyo-black theme) ----------
  programs.btop = {
    enable = true;
    settings = {
      color_theme = "tokyo-black";
      theme_background = false;
      truecolor = true;
      vim_keys = true;
      rounded_corners = false;
      graph_symbol = "braille";
      shown_boxes = "cpu mem proc";
      update_ms = 1500;
      proc_sorting = "cpu lazy";
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      show_uptime = true;
      check_temp = true;
      show_coretemp = true;
      show_cpu_freq = true;
      clock_format = "%H:%M";
      show_battery = true;
      show_battery_watts = true;
    };
  };

  xdg.configFile."btop/themes/tokyo-black.theme".text = ''
    # Tokyo Night Pure Black theme for btop
    theme[main_bg]="#000000"
    theme[main_fg]="#c0caf5"
    theme[title]="#7aa2f7"
    theme[hi_fg]="#7dcfff"
    theme[selected_bg]="#1a1b26"
    theme[selected_fg]="#7aa2f7"
    theme[inactive_fg]="#565f89"
    theme[graph_text]="#a9b1d6"
    theme[meter_bg]="#1f2335"
    theme[proc_misc]="#7dcfff"
    theme[cpu_box]="#2a2e3f"
    theme[mem_box]="#2a2e3f"
    theme[net_box]="#2a2e3f"
    theme[proc_box]="#2a2e3f"
    theme[div_line]="#2a2e3f"
    theme[temp_start]="#9ece6a"
    theme[temp_mid]="#e0af68"
    theme[temp_end]="#f7768e"
    theme[cpu_start]="#7aa2f7"
    theme[cpu_mid]="#bb9af7"
    theme[cpu_end]="#f7768e"
    theme[free_start]="#9ece6a"
    theme[free_mid]="#7dcfff"
    theme[free_end]="#7aa2f7"
    theme[cached_start]="#7dcfff"
    theme[cached_mid]="#7aa2f7"
    theme[cached_end]="#bb9af7"
    theme[available_start]="#9ece6a"
    theme[available_mid]="#e0af68"
    theme[available_end]="#f7768e"
    theme[used_start]="#7aa2f7"
    theme[used_mid]="#bb9af7"
    theme[used_end]="#f7768e"
    theme[download_start]="#7dcfff"
    theme[download_mid]="#7aa2f7"
    theme[download_end]="#bb9af7"
    theme[upload_start]="#9ece6a"
    theme[upload_mid]="#e0af68"
    theme[upload_end]="#f7768e"
    theme[process_start]="#7aa2f7"
    theme[process_mid]="#bb9af7"
    theme[process_end]="#f7768e"
  '';

  # ---------- Fastfetch (Monochrome NixOS) ----------
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "builtin";
        source = "nixos_old_small";
        color = {
          "1" = "white";
          "2" = "bright_black";
        };
        padding = {
          top = 1;
          left = 1;
          right = 2;
        };
      };
      display = {
        separator = "  ";
        color = {
          keys = "white";
          title = "white";
          separator = "bright_black";
        };
        key.width = 10;
      };
      modules = [
        "title"
        {
          type = "separator";
          string = "─";
        }
        {
          type = "os";
          key = "OS";
        }
        {
          type = "host";
          key = "Host";
        }
        {
          type = "kernel";
          key = "Kernel";
        }
        {
          type = "uptime";
          key = "Uptime";
        }
        {
          type = "packages";
          key = "Packages";
        }
        {
          type = "wm";
          key = "WM";
        }
        {
          type = "terminal";
          key = "Terminal";
        }
        {
          type = "cpu";
          key = "CPU";
          showPeCoreCount = false;
        }
        {
          type = "memory";
          key = "Memory";
        }
        {
          type = "battery";
          key = "Battery";
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
        }
      ];
    };
  };

  # ---------- Yazi (Monochrome + Blood-Red Accents) ----------
  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      mgr = {
        ratio = [1 3 4];
        sort_by = "natural";
        sort_dir_first = true;
        linemode = "size";
        show_hidden = false;
        show_symlink = true;
        scrolloff = 4;
      };
    };
    theme = {
      mgr = {
        cwd = {
          fg = "#ffffff";
          bold = true;
        };
        hovered = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        preview_hovered = {underline = true;};
        find_keyword = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        find_position = {fg = "#888888";};
        marker_copied = {
          fg = "#ffffff";
          bg = "#ffffff";
        };
        marker_cut = {
          fg = "#7a0000";
          bg = "#7a0000";
        };
        marker_marked = {
          fg = "#aaaaaa";
          bg = "#aaaaaa";
        };
        marker_selected = {
          fg = "#ffffff";
          bg = "#ffffff";
        };
        count_copied = {
          fg = "#000000";
          bg = "#ffffff";
        };
        count_cut = {
          fg = "#ffffff";
          bg = "#7a0000";
        };
        count_selected = {
          fg = "#000000";
          bg = "#cccccc";
        };
        border_symbol = "│";
        border_style = {fg = "#333333";};
      };
      tabs = {
        active = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        inactive = {
          fg = "#888888";
          bg = "#000000";
        };
      };
      mode = {
        normal_main = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        normal_alt = {
          fg = "#ffffff";
          bg = "#222222";
        };
        select_main = {
          fg = "#000000";
          bg = "#cccccc";
          bold = true;
        };
        select_alt = {
          fg = "#cccccc";
          bg = "#222222";
        };
        unset_main = {
          fg = "#ffffff";
          bg = "#7a0000";
          bold = true;
        };
        unset_alt = {
          fg = "#ffffff";
          bg = "#3b0000";
        };
      };
      status = {
        overall = {
          fg = "#cccccc";
          bg = "#000000";
        };
        sep_left = {
          open = "";
          close = "";
        };
        sep_right = {
          open = "";
          close = "";
        };
        perm_type = {fg = "#888888";};
        perm_read = {fg = "#ffffff";};
        perm_write = {fg = "#cccccc";};
        perm_exec = {
          fg = "#ffffff";
          bold = true;
        };
        perm_sep = {fg = "#444444";};
        progress_label = {
          fg = "#ffffff";
          bold = true;
        };
        progress_normal = {
          fg = "#ffffff";
          bg = "#222222";
        };
        progress_error = {
          fg = "#ffffff";
          bg = "#7a0000";
        };
      };
      input = {
        border = {fg = "#ffffff";};
        title = {
          fg = "#ffffff";
          bold = true;
        };
        value = {fg = "#ffffff";};
        selected = {reversed = true;};
      };
      pick = {
        border = {fg = "#ffffff";};
        active = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        inactive = {fg = "#aaaaaa";};
      };
      confirm = {
        border = {fg = "#ffffff";};
        title = {
          fg = "#ffffff";
          bold = true;
        };
        body = {fg = "#cccccc";};
        btn_yes = {
          fg = "#000000";
          bg = "#ffffff";
          bold = true;
        };
        btn_no = {fg = "#888888";};
      };
      filetype.rules = [
        {
          url = "*/";
          fg = "#ffffff";
          bold = true;
        }
        {
          url = "*";
          fg = "#cccccc";
        }
      ];
    };
  };
}
