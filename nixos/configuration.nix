{
  config,
  pkgs,
  ...
}: {
  # Bootloader (systemd-boot EFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 0; # Hold Space during boot to show the menu
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.systemd.enable = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  # Nix settings & Flakes
  nix.settings = {
    experimental-features = ["nix-command" "flakes"];
    auto-optimise-store = true;
  };
  nixpkgs.config.allowUnfree = true;

  # Time zone & locale
  time.timeZone = "Asia/Jerusalem";
  i18n.defaultLocale = "en_IL";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "he_IL.UTF-8";
    LC_IDENTIFICATION = "he_IL.UTF-8";
    LC_MEASUREMENT = "he_IL.UTF-8";
    LC_MONETARY = "he_IL.UTF-8";
    LC_NAME = "he_IL.UTF-8";
    LC_NUMERIC = "he_IL.UTF-8";
    LC_PAPER = "he_IL.UTF-8";
    LC_TELEPHONE = "he_IL.UTF-8";
    LC_TIME = "he_IL.UTF-8";
  };

  # Keyboard layout
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Audio (PipeWire + ALSA + PulseAudio compatibility)
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # Bit-perfect dynamic sample-rate switching matching CX31993 hardware rates
    extraConfig.pipewire."10-audiophile" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.allowed-rates" = [44100 48000 96000 192000 384000];
        "resample.quality" = 10;
      };
    };

    # Jcally JM6 Pro (CX31993+MAX97220): full 32-bit headroom, native rates, no idle pop
    wireplumber.extraConfig."10-jcally-dac" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            {
              "node.name" = "~alsa_output.usb-Synaptics_CX31993_MAX97220_HiFiAudio-.*";
            }
          ];
          actions = {
            update-props = {
              "audio.format" = "S32LE";
              "audio.allowed-rates" = "44100,48000,96000,192000,384000";
              "session.suspend-timeout-seconds" = 0;
            };
          };
        }
      ];
    };
  };

  # Polkit & PAM for swaylock
  security.polkit.enable = true;
  security.pam.services.swaylock = {};

  # Compositor: Niri (declarative config via niri-flake, binary from nixpkgs)
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };

  # Login manager: greetd + tuigreet -> niri-session
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --asterisks --cmd niri-session";
        user = "greeter";
      };
    };
  };

  # Dynamic binary compatibility
  programs.nix-ld.enable = true;

  # User account
  users.users.perseus = {
    isNormalUser = true;
    description = "perseus";
    extraGroups = ["networkmanager" "wheel" "audio" "video"];
  };

  # Core system packages
  environment.systemPackages = with pkgs; [
    neovim
    git
    wget
    curl
    alejandra
    nixd
    xwayland-satellite
    brightnessctl
    playerctl
    pavucontrol
    google-chrome
  ];

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  # Do NOT change this value.
  system.stateVersion = "26.11";
}
