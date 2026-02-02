{ config, pkgs, inputs, ... }:

{
  imports = [
    ./modules/waybar.nix
    ./modules/git.nix
    ./modules/zsh.nix
    ./modules/nixvim.nix
    ./modules/zen-browser.nix
    ./modules/hyprland.nix
    ./modules/kitty.nix
    ./modules/walker.nix
  ];

  home = {
    username = "attar";
    homeDirectory = "/home/attar";
    stateVersion = "25.11";
    sessionVariables = { NIXOS_OZONE_WL = "1"; };

    packages = with pkgs; [
      jcal
      lm_sensors
      hyprshot
      hyprlock
      cava
      onefetch
      black
      nixpkgs-fmt
      nodePackages.prettier
      nodejs
      tree-sitter
      ripgrep
      swww
      wallust
      waypaper
      matugen
      vesktop
      fastfetch
      superfile
      zoxide
      fd
      neovim-remote
      networkmanagerapplet
      python3
    ];
  };

  # TODO xdg.mimeApps.defaultApplications = {}; -> default apps for each different kind of file.
  xdg = {
    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = "*";
    };
  };

  # home.file.".config/btop".source = ./config/btop;

}





