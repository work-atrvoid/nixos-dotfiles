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
    ./modules/hyprlock.nix
    ./modules/swaync.nix
  ];

  home = {
    username = "attar";
    homeDirectory = "/home/attar";
    stateVersion = "25.11";
    sessionVariables = { NIXOS_OZONE_WL = "1"; };

    packages = with pkgs; [
      libnotify
      go
      wl-clipboard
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
      vlc
      feh
      loupe
      amberol
      evince
    ];
  };

  xdg = {
    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = "*";
    };

    mimeApps.defaultApplications = {
      "x-scheme-handler/http" = "zen.desktop";
      "x-scheme-handler/https" = "zen.desktop";
      "text/*" = "nvim.desktop";
      "application/pdf" = "evince.desktop";
      "inode/directory" = "superfile.desktop";
      "image/*" = "loupe.desktop";
      "audio/*" = "amberol.desktop";
      "video/*" = "vlc.desktop";
    };
  };
  programs.btop.enable = true;
  services.swaync.enable = true;
  services.amberol.enable = true;

}





