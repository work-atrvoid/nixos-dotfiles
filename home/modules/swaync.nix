{ config, ... }:
{
  stylix.targets.swaync.enable = false;
  services.swaync = {
    enable = true;
    settings = {
      "$schema" = "/etc/xdg/swaync/configSchema.json";

      positionX = "right";
      positionY = "top";
      layer = "overlay";

      control-center-margin-top = 10;
      control-center-margin-bottom = 10;
      control-center-margin-right = 10;
      control-center-margin-left = 10;

      notification-icon-size = 64;
      notification-body-image-height = 100;
      notification-body-image-width = 200;

      timeout = 3;
      timeout-low = 2;
      timeout-critical = 0;

      fit-to-screen = true;

      control-center-width = 500;
      control-center-height = 1025;
      notification-window-width = 440;

      keyboard-shortcuts = true;
      image-visibility = "when-available";
      transition-time = 200;

      hide-on-clear = true;
      hide-on-action = true;
      script-fail-notify = true;

      widgets = [
        "title"
        "dnd"
        "notifications"
        "mpris"
        "volume"
        "buttons-grid"
      ];

      widget-config = {
        title = {
          text = "Notification Center";
          clear-all-button = true;
          button-text = "󰆴 Clear All";
        };

        dnd = {
          text = "Do Not Disturb";
        };

        label = {
          max-lines = 10;
          text = "Notification Center";
        };

        mpris = {
          image-size = 96;
          image-radius = 7;
        };

        volume = {
          label = "󰕾";
          show-per-app = true;
        };

        buttons-grid = {
          actions = [
            {
              label = "󰐥";
              command = "swaync-client -cp & systemctl poweroff";
            }
            {
              label = "󰜉";
              command = "swaync-client -cp & systemctl reboot";
            }
            {
              label = "󰌾";
              command = "swaync-client -cp & hyprlock";
            }
            {
              label = "󰍃";
              command = "swaync-client -cp & hyprctl dispatch exit";
            }
            {
              label = "󰖩";
              command = "swaync-client -cp & nm-connection-editor";
            }
            {
              label = "󰂯";
              command = "blueman-manager";
            }
          ];
        };
      };
    };
    style = ''
      
      @define-color cc-bg #${config.lib.stylix.colors.base00};
      @define-color noti-border-color #${config.lib.stylix.colors.base00};
      @define-color noti-bg #${config.lib.stylix.colors.base01};
      @define-color noti-bg-darker #${config.lib.stylix.colors.base02};
      @define-color noti-bg-hover #${config.lib.stylix.colors.base01};
      @define-color noti-bg-focus rgba(40, 40, 40, 0.6);

      @define-color text-color #${config.lib.stylix.colors.base05};
      @define-color text-color-disabled #${config.lib.stylix.colors.base04};
      @define-color bg-selected #${config.lib.stylix.colors.base0A}; 

      * {
        font-weight: bold;
      	font-size: 14px;
        color: @text-color;
      }

      list,
      listview,
      row,
      listview row,
      listview row:selected,
      listview row:hover,
      listview row:focus,
      listview row:active {
        background-color: transparent;
        background-image: none;
        box-shadow: none;
        outline: none;
      }

      .control-center .notification-row:focus,
      .control-center .notification-row:hover {
          opacity: 1;
      }

      .notification-row {
          outline: none;
          margin: 5px;
          padding: 0;
      }
 
      .notification {
          margin: 0px;
      }
 
      .notification-content {
          background: @cc-bg;
          padding: 7px;
          border-radius: 5px;
          margin: 0;
      }
 
      .close-button {
          background: #${config.lib.stylix.colors.base09};
          color: @cc-bg;
          text-shadow: none;
          padding: 0;
          border-radius: 3px;
          margin-top: 10px;
          margin-right: 10px;
      }
 
      .close-button:hover {
          box-shadow: none;
          background: #fabd2f;
          transition: all .15s ease-in-out;
          border: none
      }
 

      .notification-action {
        color: #${config.lib.stylix.colors.base06};
        border: 2px solid #${config.lib.stylix.colors.base03};
        background: @cc-bg;
      }
 
      .notification-default-action:hover,
      .notification-action:hover {
          color: #${config.lib.stylix.colors.base06};
          background: #${config.lib.stylix.colors.base01};
      }
 
      .summary {
      	padding-top: 7px;
          font-size: 13px;
          color: #${config.lib.stylix.colors.base06};
      }
 
      .time {
          font-size: 12px;
          color: #d79921;
          margin-right: 30px
      }
 
      .body {
          font-size: 12px;
          color: #${config.lib.stylix.colors.base06};
      }
 
      .control-center {
          background: @cc-bg;
          border: 2px solid #85796f;
          border-radius: 10px;
      }
 
      .control-center-list {
          background: transparent
      }
 
      .control-center-list-placeholder {
          opacity: .5
      }
 
      .floating-notifications {
          background: transparent
      }
 
      .blank-window {
          background: alpha(black, 0.1)
      }
 
      .widget-title {
          color: #f9f5d7;
          background: @noti-bg-darker;
          padding: 5px 10px;
          margin: 10px 10px 5px 10px;
          font-size: 1.5rem;
          border-radius: 5px;
      }
 
      .widget-title>button {
          font-size: 1rem;
          color: @text-color;
          text-shadow: none;
          background: @noti-bg;
          box-shadow: none;
          border-radius: 5px;
      }
 
      .widget-title>button:hover {
          background: #d79921;
          color: @cc-bg;
      }
 
      .widget-dnd {
          background: @noti-bg-darker;
          padding: 5px 10px;
          margin: 5px 10px 10px 10px;
          border-radius: 5px;
          font-size: large;
          color: #${config.lib.stylix.colors.base05};
      }
 
      .widget-dnd>switch {
          border-radius: 4px;
          background: #665c54;
      }
 
      .widget-dnd>switch:checked {
          background: #d79921;
          border: 1px solid #d79921;
      }
 
      .widget-dnd>switch slider {
          background: @cc-bg;
          border-radius: 5px
      }
 
      .widget-dnd>switch:checked slider {
          background: @cc-bg;
          border-radius: 5px
      }
 
      .widget-label {
          margin: 10px 10px 5px 10px;
      }
 
      .widget-label>label {
          font-size: 1rem;
          color: @text-color;
      }
 
      .widget-mpris {
          color: @text-color;
          background: @noti-bg-darker;
          padding: 5px 10px 0px 0px;
          margin: 5px 10px 5px 10px;
          border-radius: 10px;
      }
 
      .widget-mpris > box > button {
          border-radius: 5px;
      }
 
      .widget-mpris-player {
          padding: 5px 10px;
          margin: 10px
      }
 
      .widget-mpris-title {
          font-weight: 700;
          font-size: 1.25rem
      }
 
      .widget-mpris-subtitle {
          font-size: 1.1rem
      }
 
      .widget-buttons-grid {
          font-size: x-large;
          padding: 5px;
          margin: 5px 10px 10px 10px;
          border-radius: 5px;
          background: @noti-bg-darker;
      }
 
      .widget-buttons-grid>flowbox>flowboxchild>button {
          margin: 3px;
          background: @cc-bg;
          border-radius: 5px;
          color: @text-color
      }
 
      .widget-buttons-grid>flowbox>flowboxchild>button:hover {
          background: #d79921;
          color: @cc-bg;
      }
 
      .widget-menubar>box>.menu-button-bar>button {
          border: none;
          background: transparent
      }
 
      .topbar-buttons>button {
          border: none;
          background: transparent
      }
    '';

  };
}
