{ config, pkgs, inputs, lib, ... }:
let
  terminal = "${pkgs.kitty}/bin/kitty";
  fileManager = "kitty ${pkgs.superfile}/bin/superfile";
  menu = "${inputs.walker.packages."x86_64-linux".walker}/bin/walker";

  startupScript = pkgs.writeShellScriptBin "hypr-startup" ''
    ${pkgs.waypaper}/bin/waypaper --restore &
    ${pkgs.waybar}/bin/waybar &
    ${inputs.walker.packages."x86_64-linux".walker}/bin/walker --gapplication-service  
  '';

  shutdownMenu = pkgs.writeShellScriptBin "shutdownMenu" ''
    choice=$(echo -e " 󰐥    Shutdown\n 󰜉    Reboot\n 󰌾    Lock\n 󰍃    Logout" | walker --dmenu --placeholder "Power menu" --minheight -1)

    case "$choice" in
      *Shutdown) systemctl poweroff ;;
      *Reboot) systemctl reboot ;;
      *Lock)  
        sleep 0.3
        hyprlock;;
      *Logout) hyprctl dispatch exit 1;;
    esac
  '';

  updateMenu = pkgs.writeShellScriptBin "updateMenu" ''
    choice=$(echo -e " 🛠️    System Rebuild\n 🗑   Garbage Collect" | walker --dmenu --minheight -1 -n)

    case "$choice" in
      *Rebuild)
        kitty --class=floating bash -c "
        if sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles; then 
          printf \"\\e[32mBuild done successfully!\\e[0m\\n\";
          notify-send \" ✅ Rebuilt Successfully\" \"              System has been rebuilt successfully.\" -a Updater -u normal
        else
          printf \"\\e[31mBuild failed! Check the output above.\\e[0m\\n\";
          read -p \"Press Enter to close...\";
        fi
        "
        ;;
      *Collect)
        nix-collect-garbage -d
        notify-send " ✅ Cleaned Successfully!" "              System has been cleaned successfully." -a Updater -u normal
        ;;
    esac
  '';


  vpnMenu = pkgs.writeShellScriptBin "vpnMenu" ''
    current_iface="$(sudo wg show | grep -oP 'interface: \K\S+')"
    first_item=""

    if [ -n "$current_iface" ]; then  first_item="Turn off [ $current_iface ]\n"
    fi


    choice=$({ printf "$first_item"; ls /etc/wireguard/ | sed 's/\.conf$//'; } | walker --dmenu "Vpn Menu" --minheight -1 -n)

    case "$choice" in
          "");;
          *off*) 
            sudo wg-quick down "$current_iface"
            pkill -RTMIN+1 waybar
            notify-send " 🔴 Disabled Wireguard Interface" "$current_iface has turned off." -a Wiregurad -u normal
            ;;
          *) 
            sudo wg-quick down $current_iface
            sudo wg-quick up $choice
            pkill -RTMIN+1 waybar
            notify-send " 🟢 Enabled Wireguard Interface" "$choice has turned on." -a Wiregurad -u normal
          ;;
    esac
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
        "col.active_border" = lib.mkForce "rgb(${config.lib.stylix.colors.base05})";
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
        "$mainMod,F4,exec,${shutdownMenu}/bin/shutdownMenu"
        "$mainMod,g,exec,${pkgs.hyprlock}/bin/hyprlock"
        "$mainMod,v,exec,${inputs.walker.packages."x86_64-linux".walker}/bin/walker --provider clipboard"
        "$mainMod,period,exec,${inputs.walker.packages."x86_64-linux".walker}/bin/walker --provider symbols"
        "$mainMod,F12,exec,${updateMenu} /bin/updateMenu"
        "$mainMod,a,exec,swaync-client -op"
        "$mainMod,w,exec,${vpnMenu}/bin/vpnMenu"

        "$mainMod,h,movefocus,l"
        "$mainMod,l,movefocus,r"
        "$mainMod,k,movefocus,u"
        "$mainMod,j,movefocus,d"

        "$mainMod SHIFT, H, movewindow, l"
        "$mainMod SHIFT, J, movewindow, d"
        "$mainMod SHIFT, K, movewindow, u"
        "$mainMod SHIFT, L,movewindow, r"

        "$mainMod,1,workspace,1"
        "$mainMod,2,workspace,2"
        "$mainMod,3,workspace,3"
        "$mainMod,4,workspace,4"
        "$mainMod,5,workspace,5"
        "$mainMod,6,workspace,6"

        "$mainMod SHIFT,1,movetoworkspace,1"
        "$mainMod SHIFT,2,movetoworkspace,2"
        "$mainMod SHIFT,3,movetoworkspace,3"
        "$mainMod SHIFT,4,movetoworkspace,4"
        "$mainMod SHIFT,5,movetoworkspace,5"
        "$mainMod SHIFT,6,movetoworkspace,6"


        "$mainMod CTRL,1,movetoworkspacesilent,1"
        "$mainMod CTRL,2,movetoworkspacesilent,2"
        "$mainMod CTRL,3,movetoworkspacesilent,3"
        "$mainMod CTRL,3,movetoworkspacesilent,4"
        "$mainMod CTRL,3,movetoworkspacesilent,5"
        "$mainMod CTRL,3,movetoworkspacesilent,6"

      ];

      bindm = [
        "$mainMod,mouse:272,movewindow"
        "$mainMod,mouse:273,resizewindow"
      ];

      windowrule = [
        "suppressevent maximize,class:.*"
        "nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"
        "float,center,size (400 400), class:^(floating)$"
      ];
    };
  };
}


