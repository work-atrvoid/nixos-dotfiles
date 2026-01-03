{ config, lib, pkgs, ... }@inputs:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.overlays = [
    (import ./fonts/custom-fonts.nix)
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.blacklistedKernelModules = [ "nouveau" ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  networking.hostName = "onix";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Tehran";

  services.getty.autologinUser = "attar";
  services.xserver.videoDrivers = [ "nvidia" ];
  services.gvfs.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  hardware.graphics.enable = true;
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = false;
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";
  };

  users.users.attar = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    neovim
    dunst
    wget
    git
    kitty
    waybar
    hyprpaper
    nautilus
    wofi
    waybar
    btop
    pulseaudio
    wireplumber
    networkmanager
    gcc
    tree
    bat
    fzf
    vazir-fonts
    kitty
  ];

  stylix.enable = true;
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
  stylix.targets.qt.enable = true;
  stylix.cursor = {
    package = pkgs.capitaine-cursors-themed;
    name = "Capitaine Cursors (Gruvbox)";
    size = 32;
  };
  stylix.fonts = {
    serif = {
      package = pkgs.fira-sans;
      name = "Fira Sans";
    };

    sansSerif = {
      package = pkgs.fira-sans;
      name = "Fira Sans";
    };

    monospace = {
      package = pkgs.nerd-fonts.fira-code;
      name = "FiraCode Nerd Font Mono";
    };

    emoji = {
      package = pkgs.apple-color-emojis;
      name = "Apple Color Emoji";
    };
  };

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.hurmit
      apple-color-emojis
      fira-sans
      nothing-font
      vazir-fonts
    ];

    fontconfig = {
      defaultFonts = {
        serif = [ "Fira Sans" "Vazirmatn" ];
        sansSerif = [ "Fira Sans" "Vazirmatn" ];
        monospace = [ "FiraCode Nerd Font Mono" "Vazirmatn" ];
      };
    };
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.11";
}


