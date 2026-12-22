{pkgs, ...}: {
  home.packages = with pkgs; [
    rmpc
    mpc
  ];

  # ---------- MPD (Direct ALSA Jcally DAC + PipeWire fallback) ----------
  services.mpd = {
    enable = true;
    musicDirectory = "/home/perseus/Music";
    network = {
      listenAddress = "127.0.0.1";
      port = 6600;
    };
    extraConfig = ''
      auto_update "yes"

      audio_output {
          type "pipewire"
          name "PipeWire"
      }

      audio_output {
          type "alsa"
          name "Jcally DAC (Direct ALSA)"
          device "hw:CARD=HiFiAudio,DEV=0"
          auto_resample "no"
          auto_format "no"
          auto_channels "no"
          mixer_type "hardware"
          mixer_control "Headset"
          enabled "no"
      }
    '';
  };

  # ---------- rmpc config & monochrome theme ----------
  xdg.configFile."rmpc/config.ron".source = ../assets/rmpc-config.ron;
  xdg.configFile."rmpc/themes/monochrome.ron".source = ../assets/rmpc-monochrome.ron;
}
