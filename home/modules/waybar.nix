{ pkgs, ... }: {

  programs.waybar = {
    enable = true;

    settings.main = {
      mainBar = {
        layer = "top";
        position = "top";

        modules-left = [
          "hyprland/workspaces"

        ];
        modules-center = [
          "custom/hello-from-waybar"
        ];
        modules-right = [
          "mpd"
          "custom/mymodule #with-css-id"
          "temperature"
        ];

        "sway/workspaces" = {
          disable-scroll = true;
          all-outputs = true;
        };
        "custom/hello-from-waybar" = {
          format = "hello {}";
          max-length = 40;
          interval = "once";
          exec = pkgs.writeShellScript "hello-from-waybar" ''
            echo "from within waybar"
          '';
        };
      };
    };
  };

}
