{ config, lib, ... }:

{
  programs.hyprlock = {
    enable = true;
    settings = {
      background = {
        path = "screenshot";
        blur_passes = 3;
        contrast = 0.8916;
        brightness = 0.8172;
        vibrancy = 0.1696;
        vibrancy_darkness = 0.0;
      };
      input-field = {
        inner_color = lib.mkForce "rgba(255, 255, 255, 0)";
        dots_size = 0.3;
        dots_spacing = 0.3;
        size = "340, 100";
        outline_thickness = 2;
        fail_text = "<span face=\"Ndot 55\">Authentication Failed</span>";
        placeholder_text = "<span face=\"Ndot 55\">Awaiting Password</span>";
      };
      extraConfig = ''

        label {
            text = <span face="Ndot 55">$TIME</span>
            color = rgb(${config.lib.stylix.colors.base04})
            font_size = 100
            font_family = Ndot 55
            position = 0, 110
            halign = center
            valign = center
        }

         label {
            text = <span face="Ndot 55">$USER is away!</span>
            color = rgb(${config.lib.stylix.colors.base06})
            font_size = 22
            font_family = Ndot 55
            position = 0, 3
            halign = center
            valign = bottom
        }
      '';
    };
  };
}
