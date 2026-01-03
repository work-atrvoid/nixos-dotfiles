{ lib, config, pkgs, ... }: {
  programs.kitty = lib.mkForce {

    enable = true;
    settings = {
      font_size = 14;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      mouse_hide_wait = 1;
      window_padding_width = 5;
      window_margin_width = 5;
      background_opacity = 0.6;
      background_blur = 1;
      enable_wayland = "yes";
      sync_to_monitor = "yes";
      copy_on_select = "yes";
      dynamic_background_opacity = "yes";
      single_window_margin_width = 0;
      single_window_padding_width = 0;
      window_border_width = "2pt";
      enabled_layouts = "tall";
    };
    keybindings = {
      "F1" = "launch --type=window --cwd=current";
      "F2" = "launch --cwd=current ${config.programs.nixvim.build.package}/bin/nvim .";
      "F3" = "launch --type=window --cwd=current ${config.programs.nixvim.build.package}/bin/nvim .";
      "F4" = "launch --cwd=current ${pkgs.superfile}/bin/superfile";
    };
  };
}


  

