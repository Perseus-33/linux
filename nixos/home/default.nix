{pkgs, ...}: {
  imports = [
    ./niri.nix
    ./wayland.nix
    ./cli.nix
    ./music.nix
    ./librewolf.nix
  ];

  home.username = "perseus";
  home.homeDirectory = "/home/perseus";
  home.stateVersion = "26.11";

  # Let Home Manager manage itself
  programs.home-manager.enable = true;

  # Add ~/.local/bin to PATH (for agy and user scripts)
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  # Consistent dark/Wayland environment hints
  home.sessionVariables = {
    EDITOR = "nvim";
    TERMINAL = "alacritty";
    BROWSER = "librewolf";
    NIXOS_OZONE_WL = "1";
  };
}
