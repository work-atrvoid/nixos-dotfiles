{ pkgs, ... }:
let
  persianDate = pkgs.writeShellScriptBin "persianDate" ''
    today=$(jdate +%d)
    today_fa=$(echo "$today" | sed 'y/0123456789/۰۱۲۳۴۵۶۷۸۹/')

    raw_calendar=$(jcal -y -p 2>/dev/null | sed -r 's/\x1B\[[0-9;]*[mK]//g')

    calendar=$(echo "$raw_calendar" | sed 'y/0123456789/۰۱۲۳۴۵۶۷۸۹/')
    calendar=$(echo "$calendar" | sed -E \
        -e "s/(فروردین|اردیبهشت|خرداد|تیر|مرداد|شهریور|مهر|آبان|آذر|دی|بهمن|اسفند)/<span foreground='#d79921'><b>\1<\/b><\/span>/g" \
        -e "s/(شن|یک|دو|سه|چه|پن|جم)/<span foreground='#458588'>\1<\/span>/g")
    calendar=$(printf "%s" "$calendar" | sed ':a;N;$!ba;s/\n/\\n/g')

    today_full=$(jdate +%Y/%m/%d | sed 'y/0123456789/۰۱۲۳۴۵۶۷۸۹/')

    printf "{ \"text\": \"%s\", \"tooltip\": \"<span font_family="\'"Vazir Code FD"\'" foreground="\'"#ebdbb2"\'">%s</span>\", \"markup\": \"pango\" }\n" \
        "$today_full" "$calendar"
  '';

  vpnStatus = pkgs.writeShellScriptBin "vpnStatus" ''
    current_iface="$(sudo wg show | grep -oP 'interface: \K\S+')"

    if [ -n "$current_iface" ]; then
       echo "{\"text\":\"<span color='#b8bb26'> 󰦝 </span>\", \"tooltip\":\"Active: $current_iface\"}";
     else
       echo "{\"text\":\"<span color='#b8bb26'> 󰒙 </span>\", \"tooltip\":\"Disabled\"}";
    fi
  '';

  changeAudio = pkgs.writeShellScriptBin "changeAudio" ''
    mapfile -t sinks < <(pactl list short sinks | awk '{print $2}')
    current_sink=$(pactl info | awk -F': ' '/Default Sink/{print $2}')

    current_index=-1
    for i in "''${!sinks[@]}"; do
        if [[ "''${sinks[i]}" == "$current_sink" ]]; then
            current_index=$i
            break
        fi
    done

    if [[ $current_index -eq -1 ]]; then
        current_index=0
    fi

    next_index=$(( (current_index + 1) % ''${#sinks[@]} ))

    pactl set-default-sink "''${sinks[next_index]}"

    sink_name=$(pactl list sinks | grep -A2 "Name: ''${sinks[next_index]}" |
      grep "Description" |
      cut -d: -f2 | xargs)

  '';
in
{
  stylix.targets.waybar.enable = false;
  programs.waybar = {
    enable = true;

    settings.main = {

      mode = "dock";
      spacing = 0;
      reload_style_on_change = true;
      fixed-center = true;
      margin-left = 7;
      margin-right = 7;
      margin-top = 3;
      height = 28;
      layer = "top";

      modules-left = [
        "custom/right-in#1"
        "custom/distro"
        "custom/right-out#1"
        "custom/right-after#0"
        "custom/right-after#1"
        "custom/right-in#2"
        "hyprland/workspaces"
        "custom/right-out#2"
        "custom/right-after#2"
        "custom/right-after#3"
        "custom/right-in#3"
        "hyprland/window#class"
        "custom/right-out#3"
        "custom/right-after#4"
        "custom/right-after#5"
        "custom/right-in#4"
        "custom/right-after#6"
        "hyprland/window#title"
        "custom/right-out#4"
        "custom/right-after#7"
      ];

      modules-center = [ "cava" ];

      modules-right = [
        "custom/left-out#5"
        "custom/vpn"
        "network"
        "custom/left-in#5"
        "custom/left-out#4"
        "hyprland/language"
        "custom/left-in#4"
        "custom/left-out#3"
        "custom/mic"
        "pulseaudio"
        "custom/left-in#3"
        "custom/left-out#2"
        #"custom/persian-weekday"
        #"custom/sun"
        "custom/persian-date"
        "custom/diag-top#1"
        "custom/diag-bot#1"
        "clock#date"
        "custom/left-in#2"
        "custom/left-out#1"
        "custom/clock"
        "clock#time"
        "clock#m"
        "custom/left-in#1"
        "custom/left-after#1"
        "custom/left-after#2"
        "custom/left-after#3"
        "custom/left-after#4"
        "custom/left-after#5"
        "custom/left-after#6"
        "custom/left-after#7"
        "custom/left-after#8"
        "custom/left-after#9"
        "custom/left-after#10"
      ];

      "custom/distro" = {
        format = "  ";
        tooltip = false;
      };

      "hyprland/workspaces" = {
        format = "{icon}";
        "format-icons" = {
          active = "";
          default = "";
        };
        "persistent-workspaces" = {
          "*" = 6;
        };
        "on-scroll-up" = "hyprctl dispatch workspace +1";
        "on-scroll-down" = "hyprctl dispatch workspace -1";
        "persistent-only" = false;
      };

      "hyprland/window#class" = {
        format = "{initialTitle}";
        rewrite = {
          "" = "Desktop";
          kitty = "Terminal";
          zsh = "Terminal";
          "~" = "Terminal";
          sh = "Terminal";
        };
        "icon-size" = 16;
        "min-length" = 16;
        "max-length" = 16;
      };

      "hyprland/window#title" = {
        format = "{title}";
        rewrite = {
          "" = "I use Nix, BTW ";
          sh = "Shell";
        };
        "min-length" = 40;
        "max-length" = 40;
        "swap-icon-label" = false;
      };

      cava = {
        framerate = 60;
        autosens = 1;
        sensitivity = 3;
        bars = 21;
        lower_cutoff_freq = 10;
        higher_cutoff_freq = 1000;
        hide_on_silence = false;
        method = "pulse";
        source = "auto";
        stereo = true;
        reverse = false;
        bar_delimiter = 0;
        monstercat = false;
        waves = false;
        noise_reduction = 0.77;
        input_delay = 1;
        "format-icons" = [
          ""
          "▁"
          "▂"
          "▃"
          "▄"
          "▅"
          "▆"
          "▇"
        ];
        actions = {
          "on-click-right" = "mode";
        };
      };

      "custom/vpn" = {
        exec = "${vpnStatus}/bin/vpnStatus";
        interval = 5;
        signal = 1;
        "return-type" = "json";
        markup = "pango";
      };

      network = {
        format = "{ifname}";
        "format-wifi" = "<span color=\"#b8bb26\"></span>";
        "format-ethernet" = "<span color=\"#b8bb26\">󰱓</span>";
        "format-disconnected" = "<span color=\"#fb4934\">󰌙</span>";
        "tooltip-format" = "{ifname} via {gwaddr} 󰊗";
        "tooltip-format-wifi" = "{essid} ({signalStrength}%) ";
        "tooltip-format-ethernet" = "{ifname} 󰈀 {ipaddr}/{cidr} ";
        "tooltip-format-disconnected" = "Disconnected";
        "mix-length" = 3;
        "min-length" = 3;
      };

      "hyprland/language" = {
        format = "{} ";
        "format-en" = " 🇺🇸 <span color=\"#83a598\">E</span><span color=\"#fb4934\">N</span>";
        "format-fa" = " 🇮🇷 <span color=\"#fb4934\">F</span><span color=\"#b8bb26\">A</span>";
      };

      "custom/mic" = {
        exec = "bash -c 'm=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk \"{print \\$2}\"); v=$(pactl get-source-volume @DEFAULT_SOURCE@ | awk -F\"/\" \"NR==1{print \\$2}\" | tr -d \" %\"); [ \"$m\" = yes ] && echo \"{\\\"text\\\":\\\"<span color=\\\\\\\"#fb4934\\\\\\\"> 󰍭 </span>\\\",\\\"tooltip\\\":\\\"Mic muted\\\"}\" || echo \"{\\\"text\\\":\\\"<span color=\\\\\\\"#83a598\\\\\\\"> 󰍬</span> $v% \\\",\\\"tooltip\\\":\\\"Mic $v%\\\"}\"'";
        interval = 2;
        "return-type" = "json";
        markup = "pango";
        "on-click" = "pactl set-source-mute @DEFAULT_SOURCE@ toggle";
        "on-scroll-up" = "pactl set-source-volume @DEFAULT_SOURCE@ +2%";
        "on-scroll-down" = "pactl set-source-volume @DEFAULT_SOURCE@ -2%";
        "min-length" = 9;
        "max-length" = 9;
        tooltip = false;
      };

      pulseaudio = {
        format = "<span color=\"#83a598\">{icon}</span> {volume}%";
        "format-muted" = "<span color=\"#fb4934\"></span>";
        "format-icons" = {
          default = [
            ""
            ""
            ""
          ];
        };
        "min-length" = 9;
        "max-length" = 9;
        "scroll-step" = 2;
        "on-click-right" = "pactl set-sink-mute @DEFAULT_SINK@ toggle";
        "on-click" = "${changeAudio}/bin/changeAudio";
        "ignored-sinks" = [
          "Easy Effects Sink"
        ];
      };

      "custom/persian-weekday" = {
        exec = "echo '<span face=\"Vazir Code FD\">'$(jdate +%g) '</span> '";
        interval = 60;
        markup = "pango";
        tooltip = false;
        "min-length" = 5;
        "max-length" = 5;
      };

      "custom/persian-date" = {
        format = "{}   ";
        exec = "${persianDate}/bin/persianDate";
        interval = 60;
        "return-type" = "json";
        tooltip = true;
        "min-length" = 8.5;
        "max-length" = 8.5;
      };

      "clock#date" = {
        format = " {:%d/%m/%Y} ";
        "tooltip-format" = "<tt><small>{calendar}</small></tt>";
        calendar = {
          mode = "year";
          "mode-mon-col" = 3;
          "weeks-pos" = "right";
          "on-scroll" = 1;
          format = {
            months = "<span color='#d79921'><b>{}</b></span>";
            days = "<span color='#ebdbb2'>{}</span>";
            weeks = "<span color='#928374'>W{}</span>";
            weekdays = "<span color='#458588'><b>{}</b></span>";
            today = "<span color='#cc241d'><b><u>{}</u></b></span>";
          };
        };
        actions = {
          "on-click-right" = "mode";
          "on-scroll-up" = "shift_up";
          "on-scroll-down" = "shift_down";
        };
      };

      "clock#time" = {
        format = "{:%I:%M}";
        tooltip = false;
      };

      "clock#m" = {
        format = "{:%p} ";
        tooltip = false;
      };

      "custom/sun" = {
        format = "  ";
        tooltip = false;
      };

      "custom/clock" = {
        format = "  ";
        tooltip = false;
      };

      "custom/right-after#0" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#1" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#2" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#3" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#4" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#5" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#6" = {
        format = "";
        tooltip = false;
      };

      "custom/right-after#7" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#1" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#2" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#3" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#4" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#5" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#6" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#7" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#8" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#9" = {
        format = "";
        tooltip = false;
      };

      "custom/left-after#10" = {
        format = "";
        tooltip = false;
      };

      "custom/right-out#1" = {
        format = "";
        tooltip = false;
      };

      "custom/right-out#2" = {
        format = "";
        tooltip = false;
      };

      "custom/right-out#3" = {
        format = "";
        tooltip = false;
      };

      "custom/right-out#4" = {
        format = "";
        tooltip = false;
      };

      "custom/right-in#1" = {
        format = "";
        tooltip = false;
      };

      "custom/right-in#2" = {
        format = "";
        tooltip = false;
      };

      "custom/right-in#3" = {
        format = "";
        tooltip = false;
      };

      "custom/right-in#4" = {
        format = "";
        tooltip = false;
      };

      "custom/left-in#1" = {
        format = "";
        tooltip = false;
      };

      "custom/left-in#2" = {
        format = "";
        tooltip = false;
      };

      "custom/left-in#3" = {
        format = "";
        tooltip = false;
      };

      "custom/left-in#4" = {
        format = "";
        tooltip = false;
      };

      "custom/left-in#5" = {
        format = "";
        tooltip = false;
      };

      "custom/diag-bot#1" = {
        format = "";
        tooltip = false;
      };

      "custom/diag-top#1" = {
        format = "";
        tooltip = false;
      };

      "custom/left-out#1" = {
        format = "";
        tooltip = false;
      };

      "custom/left-out#2" = {
        format = "";
        tooltip = false;
      };

      "custom/left-out#3" = {
        format = "";
        tooltip = false;
      };

      "custom/left-out#4" = {
        format = "";
        tooltip = false;
      };

      "custom/left-out#5" = {
        format = "";
        tooltip = false;

      };
    };

    style = ''
      /* ---------- Base16 Colors ---------- */
      @define-color base00 #282828; /* background */
      @define-color base01 #3c3836;
      @define-color base02 #504945;
      @define-color base03 #665c54;
      @define-color base04 #bdae93;
      @define-color base05 #d5c4a1; /* foreground */
      @define-color base06 #ebdbb2;
      @define-color base07 #fbf1c7;
      @define-color base08 #fb4934; /* red */
      @define-color base09 #fe8019; /* orange */
      @define-color base0A #fabd2f; /* yellow */
      @define-color base0B #b8bb26; /* green */
      @define-color base0C #8ec07c; /* aqua */
      @define-color base0D #83a598; /* blue */
      @define-color base0E #d3869b; /* purple */
      @define-color base0F #d65d0e;
      @define-color base0F #d65d0e;

      * {
      font-family: "FiraCode Nerd Font Propo";
      font-size: 16px;
      font-weight: bold;
      margin: 0;
      padding: 0;
      background-color: @transparent;
      }

      tooltip {
      background-color: alpha(@base01, 0.95);
      }
      /* ---------- Modules ---------- */

      #custom-distro {
      background-color: @base01;
      color: @base0C;
      font-size: 22px;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }

      #workspaces {
      background-color: @base01;
      font-size: 22px;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }

      #workspaces button {
      color: @base07;
      padding: 0 10px;
      border-radius: 0;
      }

      #workspaces button:hover {
      color: @base0A;
      }

      #workspaces button.active label {
      color: @base0A;
      }

      #window.class,
      #clock.m,
      #clock.time,
      #clock.date,
      #custom-clock,
      #pulseaudio,
      #language,
      #custom-vpn,
      #network,
      #custom-mic {
      background-color: @base01;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }

      #custom-persian-date,
      #custom-sun,
      #custom-persian-weekday {
      background-color: @base03;
      color: @base06;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }

      #window.title {
      margin-left: -2px;
      padding-left: 3px;
      padding-right: 3px;
      background-color: @base01;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }

      #clock.m {
      font-size: 13px;
      }
      #custom-vpn {
      font-size: 22px;
      }
      #network {
      font-size: 22px;
      }

      #custom-sun {
      color: @base0A;
      }

      #custom-clock {
      color: @base0A;
      }

      /* ---------- Dividers ---------- */

      #custom-right-in,
      #custom-right-out,
      #custom-left-in,
      #custom-left-out {
      color: @base01;
      font-size: 21px;
      }

      #custom-right-after,
      #custom-left-after,
      #custom-diag-bot {
      font-size: 22px;
      }

      #custom-right-in,
      #custom-left-in {
      color: @base01;
      font-size: 19px;
      box-shadow:
      inset 0 2.5px 0 @base05,
      inset 0 -2.2px 0 @base05;
      }

      #custom-right-in.2,
      #custom-right-in.3,
      #custom-right-in.4,
      #custom-left-out {
      margin-left: -5px;
      }

      #custom-right-after.0 {
      margin-left: -128px;
      }
      #custom-right-after.1 {
      margin-left: -14px;
      }
      #custom-right-after.2 {
      margin-left: -493px;
      }
      #custom-right-after.3 {
      margin-left: -14px;
      }
      #custom-right-after.4 {
      margin-left: -357px;
      }

      #custom-right-after.5 {
      margin-left: -14px;
      }

      #custom-right-after.6 {
      margin-left: -12px;
      }
      #custom-right-after.7 {
      margin-left: -15px;
      }

      #custom-left-out.2 {
      color: @base03;
      }

      #custom-left-after.1 {
      margin-left: -1692px;
      }
      #custom-left-after.2 {
      margin-left: -1496px;
      }
      #custom-left-after.3 {
      margin-left: -1480px;
      }
      #custom-left-after.4 {
      margin-left: -1319px;
      }
      #custom-left-after.5 {
      margin-left: -1303px;
      }
      #custom-left-after.6 {
      margin-left: -918px;
      }
      #custom-left-after.7 {
      margin-left: -902px;
      }
      #custom-left-after.8 {
      margin-left: -272px;
      }
      #custom-left-after.9 {
      margin-left: -256px;
      }
      #custom-left-after.10 {
      margin-left: -14px;
      }

      #custom-diag-bot.1 {
      margin-left: -12px;
      font-size: 19px;
      color: @base01;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }
      #custom-diag-top.1 {
      font-size: 20px;
      color: @base03;
      box-shadow:
      inset 0 2px 0 @base05,
      inset 0 -2px 0 @base05;
      }
    '';
  };
}






