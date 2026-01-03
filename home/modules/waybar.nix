{ pkgs, ... }: {

  programs.waybar = {
    enable = false;

    settings.main = {
      mainBar = {
        layer = "top";
        position = "top";

        height = 40;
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
