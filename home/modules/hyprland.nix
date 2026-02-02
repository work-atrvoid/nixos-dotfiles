{ config, pkgs, inputs, lib, ... }:
let
  terminal = "${pkgs.kitty}/bin/kitty";
  fileManager = "${pkgs.nautilus}/bin/nautilus";
  menu = "${inputs.walker.packages."x86_64-linux".walker}/bin/walker";

  startupScript = pkgs.writeShellScriptBin "hypr-startup" ''
    ${pkgs.waybar}/bin/waybar &
    ${pkgs.waypaper}/bin/waypaper --restore &
    ${inputs.elephant.packages."x86_64-linux".elephant}/bin/elephant &
    ${inputs.walker.packages."x86_64-linux".walker}/bin/walker --gapplication-service
  '';
in
{
  wayland.windowManager.hyprland = {
    enable = true;

    settings = {
      monitor = [
        "DP-1,2560x1440@144,0x0,1"
      ];

      exec-once = [
        "${startupScript}/bin/hypr-startup"
      ];

      env = [
        "XCURSOR_SIZE, 24"
        "HYPRCURSOR_SIZE, 24"
      ];

      general = {
        gaps_in = 5;
        gaps_out = 5;
        border_size = 2;
        "col.active_border" = lib.mkForce "rgb(${config.lib.stylix.colors.base07})";
        resize_on_border = false;
        allow_tearing = false;
        layout = "dwindle";
      };

      dwindle = {
        force_split = 2;
      };

      decoration = {
        rounding = 10;
        rounding_power = 2;

        active_opacity = 1;
        inactive_opacity = 0.75;

        shadow = {
          enabled = true;
          range = 4;
          render_power = 3;
        };

        blur = {
          enabled = true;
          size = 5;
          passes = 2;
          vibrancy = 0.1696;
        };
      };

      animations = {
        enabled = true;
        bezier = [
          "easeOutQuint,0.23,1,0.32,1"
          "easeInOutCubic,0.65,0.05,0.36,1"
          "linear,0,0,1,1"
          "almostLinear,0.5,0.5,0.75,1"
          "quick,0.15,0,0.1,1"
        ];

        animation = [
          "global,1,10,default"
          "border,1,5.39,easeOutQuint"
          "windows,1,4.79,easeOutQuint"
          "windowsIn,1,4.1,easeOutQuint,popin 87%"
          "windowsOut,1,1.49,linear,popin 87%"
          "fadeIn,1,1.73,almostLinear"
          "fadeOut,1,1.46,almostLinear"
          "fade,1,3.03,quick"
          "layers,1,3.81,easeOutQuint"
          "workspaces,1,1.94,almostLinear,fade"
        ];
      };

      input = {
        kb_layout = "us,ir";
        kb_options =
          "grp:alt_shift_toggle,grp:ralt_rshift_toggle,caps:swapescape";
        follow_mouse = 1;
        sensitivity = 0;

        touchpad = {
          natural_scroll = false;
        };
      };

      "$mainMod" = "SUPER";
      bind = [
        "$mainMod,RETURN,exec,${terminal}"
        "$mainMod,Q,killactive,"
        "$mainMod,E,exec,${fileManager}"
        "$mainMod,S,exec,${menu}"
        "$mainMod,F,togglefloating,"
        "$mainMod,P,pseudo,"
        "$mainMod,J,togglesplit,"

        "$mainMod,h,movefocus,l"
        "$mainMod,l,movefocus,r"
        "$mainMod,k,movefocus,u"
        "$mainMod,j,movefocus,d"

        "$mainMod,1,workspace,1"
        "$mainMod,2,workspace,2"
        "$mainMod,3,workspace,3"
        "$mainMod,4,workspace,4"
        "$mainMod,5,workspace,5"
        "$mainMod,6,workspace,6"

        "$mainMod SHIFT,1,movetoworkspace,1"
        "$mainMod SHIFT,2,movetoworkspace,2"
        "$mainMod SHIFT,3,movetoworkspace,3"
      ];

      bindm = [
        "$mainMod,mouse:272,movewindow"
        "$mainMod,mouse:273,resizewindow"
      ];

      windowrule = [
        "suppressevent maximize,class:.*"
        "nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"
      ];
    };
  };
}

