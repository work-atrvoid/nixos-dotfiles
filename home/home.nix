{ config, pkgs, inputs, ... }:

{
  imports = [
    ./programs/git.nix
    ./programs/nixvim.nix
    ./programs/zen-browser.nix
  ];

  home = {
    username = "attar";
    homeDirectory = "/home/attar";
    stateVersion = "25.11";
    sessionVariables = { NIXOS_OZONE_WL = "1"; };

    packages = with pkgs; [
      wireguard-tools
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

  programs.zen-browser.enable = true;

  # home.file.".config/btop".source = ./config/btop;
}


