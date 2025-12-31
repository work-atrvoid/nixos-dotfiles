{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.blacklistedKernelModules = [ "nouveau" ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "onix";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Tehran";

  services.getty.autologinUser = "attar";
  services.xserver.videoDrivers = [ "nvidia" ];
  services.gvfs.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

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
    wget
    git
    kitty
    waybar
    hyprpaper
    nautilus
    wofi
    waybar
    btop
    networkmanager
    gcc
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
  ];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.11";
}

