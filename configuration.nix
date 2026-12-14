{ config, lib, pkgs, ... }@inputs:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.overlays = [
    (import ./fonts/custom-fonts.nix)
  ];

  environment.systemPackages = with pkgs; [
    neovim
    wget
    git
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
    wireguard-tools
    tree
    bat
    fzf
    vazir-fonts
    vazir-code-font
    kitty
    greetd
    gruvbox-plus-icons
    gruvbox-dark-gtk
  ];

  environment.variables = {
    ICON_THEME = "gruvbox-plus-icons";
    EDITOR = "nvim";
  };

  networking.hostName = "onix";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Tehran";

  boot = {
    blacklistedKernelModules = [ "nouveau" ];
    loader = {
      systemd-boot.enable = true;
      systemd-boot.configurationLimit = 5;
      timeout = 0;
      efi.canTouchEfiVariables = true;
    };
    kernelParams = [
      "quiet"
      "loglevel=3"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "udev.log_level=3"
      "vt.global_cursor_default=0"
      "splash"
    ];

    consoleLogLevel = 0;
    initrd.verbose = false;
    plymouth.enable = true;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  services = {
    sysc-greet = {
      enable = true;
      settings.default_session = {
        command = "exec Hyprland >/dev/null 2>&1";
        user = "attar";
      };

    };


    xserver.videoDrivers = [
      "nvidia"
    ];
    gvfs.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
    blueman.enable = true;
  };
  hardware = {
    graphics.enable = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = false;
    };

    bluetooth.enable = true;
  };

  i18n.defaultLocale = "en_US.UTF-8";

  users.users.attar = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
    ];
    shell = pkgs.zsh;
  };


  security.sudo = {
    enable = true;
    execWheelOnly = true;
    wheelNeedsPassword = true;

    extraConfig = "#includedir /etc/sudoers.d";
    extraRules = [
      {
        users = [ "attar" ];
        commands = [
          { command = "/run/current-system/sw/bin/wg"; options = [ "NOPASSWD" ]; }
          { command = "/run/current-system/sw/bin/wg-quick"; options = [ "NOPASSWD" ]; }
        ];
        runAs = "ALL";
      }
    ];
  };




  programs.zsh.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    targets.qt.enable = true;

    cursor = {
      package = pkgs.capitaine-cursors-themed;
      name = "Capitaine Cursors (Gruvbox)";
      size = 32;
    };

    fonts = {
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
        package = pkgs.customFonts.apple-color-emojis;
        name = "Apple Color Emoji";
      };
    };
  };

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.hurmit
      pkgs.customFonts.apple-color-emojis
      fira-sans
      pkgs.customFonts.nothing
      vazir-code-font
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


