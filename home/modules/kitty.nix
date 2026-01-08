{ lib, config, pkgs, ... }: {
  programs.kitty = lib.mkForce {

    enable = true;
    settings = {
      font_size = 14;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      mouse_hide_wait = 1;
      window_padding_width = 0;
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
      "F2" = "launch --type=overlay --cwd=current sh -c 'sel=$(${pkgs.fd}/bin/fd | ${pkgs.fzf}/bin/fzf); [ -n \"$sel\" ] && ${config.programs.nixvim.build.package}/bin/nvim \"$sel\"'";
      "F3" = "launch --type=overlay --cwd=current ${config.programs.nixvim.build.package}/bin/nvim .";
      "F4" = "launch --type=overlay --cwd=current ${pkgs.superfile}/bin/superfile";

      "shift+F12" = "launch --type=window sh -c 'if sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles; then printf \"\\e[32mBuild success!\\e[0m\\n\"; sleep 1; else printf \"\\e[31mBuild failed! Check the output above.\\e[0m\\n\"; read -p \"Press Enter to close...\"; fi'";

    };
  };
}


  


