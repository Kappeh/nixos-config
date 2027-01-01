{ config, lib, pkgs, ... }: {
  options.kappeh.desktop.waybar = {
    fixed_center = lib.mkOption {
      description = "The center block will stay in the middle of the bar whenever possible.";
      type = lib.types.bool;
      default = true;
    };

    extra_style = lib.mkOption {
      description = "Extra style concatenated to the base style.";
      type = lib.types.str;
      default = "";
    };
  };

  config = lib.mkIf config.kappeh.desktop.enable {
    stylix.targets.waybar.enable = false;

    home.packages = [ pkgs.waybar-mpris ];

    programs.waybar = {
      enable = true;

      systemd = {
        enable = true;
        targets = [ "hyprland-session.target" ];
      };

      settings.mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        output = [ config.kappeh.desktop.barOutput ];
        spacing = 0;
        fixed-center = config.kappeh.desktop.waybar.fixed_center;

        reload_style_on_change = false;

        modules-left = [
          "custom/nixos-icon"
          "hyprland/workspaces"
        ];

        modules-center = [
          "cpu"
          "temperature"
          "memory#physical"
          "memory#swap"
          "custom/tmpfs"
          "disk#raid"
          "network"
          "bluetooth"
          "upower#controller"
        ];

        modules-right = [
          "wireplumber#sink"
          "wireplumber#source"
          "backlight"
          "battery"
          "power-profiles-daemon"
          "gamemode"
          "clock"
        ];

        "custom/nixos-icon" = {
          format = "";
          tooltip = false;
        };

        "hyprland/workspaces" = {
          all-outputs = true;
          active-only = false;
        };

        cpu = {
          format = " {usage}%";
          tooltip = false;
          interval = 1;
        };

        temperature = {
          hwmon-name = "coretemp";
          tooltip = false;
          critical-threshold = 80;
          format = " {temperatureC}°C";
          format-critical = " {temperatureC}°C";
          interval = 1;
        };

        "memory#physical" = {
          format = " {used:0.1f}G";
          tooltip = false;
          interval = 1;
        };

        "memory#swap" = {
          format = "󰾴 {swapUsed:0.1f}G";
          tooltip = false;
          interval = 1;
        };

        "custom/tmpfs" = {
          format = "󰙅 {text}";
          exec = "df -h -t tmpfs | grep '/\$' | cut -w -f 3";
          tooltip = false;
          interval = 1;
        };

        "disk#raid" = {
          path = "/mnt/btrfs_root";
          format = "󰋊 {percentage_used}%";
          tooltip = false;
        };

        network = {
          format-wifi = " {bandwidthUpBits}  {bandwidthDownBits} ";
          format-ethernet = " {bandwidthUpBits}  {bandwidthDownBits} ";
          format-disconnected = "󱘖";
          tooltip = false;
          interval = 1;
        };

        bluetooth = {
          format-disabled = "";
          format-off = "";
          format-on = "";
          format-connected = " {num_connections}";
          tooltip = false;
        };

        "upower#controller" = {
          native-path = "/org/bluez/hci0/dev_F8_67_B9_47_30_C9";

          show-icon = false;
          # icon-size = 20;
          tooltip = false;
          # tooltip-spacing = 4;
          # tooltip-padding = 4;

          format = "󰊴 {percentage}";
          # format-alt = "{percentage} {time}";
          hide-if-empty = true;
          on-click = "";
        };

        "wireplumber#sink" = {
          node-type = "Audio/Sink";
          format = "{icon} {volume}%";
          format-muted = "";
          format-icons = [ "" "" "" ];
          tooltip = false;
        };

        "wireplumber#source" = {
          node-type = "Audio/Source";
          format = "{icon} {volume}%";
          format-muted = "󰍭";
          format-icons = [ "󰍬" "󰍬" "󰍬" ];
          tooltip = false;
        };

        backlight = {
          device = "intel_backlight";
          format = "{icon} {percent}%";
          tooltip = false;
          format-icons = [ "" "" "" "" "" "" "" "" "" "" "" "" "" ];
        };

        battery = {
          format = "{icon} {capacity}%";
          format-charging = "{icon} {capacity}%";
          format-icons = {
            "charging" = [ "󰢜" "󰂆" "󰂇" "󰂈" "󰢝" "󰂉" "󰢞" "󰂊" "󰂋" "󰂅" ];
            "default" = [ "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
          };
          tooltip = true;
          tooltip-foramat-discharging = "{time}";
          tooltip-foramat-charging = "{time}";
        };

        power-profiles-daemon = {
          format = "{icon}";
          tooltip = false;
          format-icons = {
            default = "";
            performance = "";
            balanced = "";
            power-saver = "";
          };
        };

        gamemode = {
          use-icon = false;
          icon-size = 0;
          icon-spacing = 0;
          format = "";
          format-alt = "";
          tooltip = false;
        };

        clock = {
          format = "󰥔 {:%A %d/%m/%Y %H:%M:%S}";
          tooltip = false;
          timezone = "Europe/London";
          interval = 1;
        };
      };

      style = let
        base_style = with config.lib.stylix.colors; ''
          * {
              font-family: Lexend, "JetBrainsMono NFP", FontAwesome6Free, SymbolsNerdFont;
              min-height: 0;
              min-width: 0;
              font-size: 14px;
              font-weight: 600;
          }

          window#waybar {
              background-color: #${base00};
              border-bottom: 2px solid #${base0D};
          }

          #workspaces button {
              padding: 5px 10px;
              margin: 5px 2.5px 8px 2.5px;
              background-color: #${base01};
              /* border: 1px solid #${base03}; */
              /* border-radius: 6px; */
              border-radius: 0px;
              border: 0px;
              color: #${base03};

              transition-property: color;
              transition-duration: 0.0s;
          }

          #workspaces button:hover {
              /* Remove default all hover effects */
              /* https://github.com/Alexays/Waybar/issues/60 */
              padding: 5px 10px;
              box-shadow: none;
              text-shadow: none;
              background-color: #${base01};
              /* border-bottom: 1px solid #${base03}; */
              /* border: 1px solid #${base03}; */
              border: 0px;
              background: #${base01};
              transition: none;
          }

          #workspaces button.active {
              color: #${base05};

              transition-property: color;
              transition-duration: 0.0s;
          }

          #workspaces button.urgent {
              color: #${base09};

              transition-property: color;
              transition-duration: 0.0s;
          }

          #custom-nixos-icon,
          #cpu,
          #temperature,
          #memory,
          #custom-tmpfs,
          #disk,
          #network,
          #bluetooth,
          #upower,
          #wireplumber,
          #backlight,
          #battery,
          #power-profiles-daemon,
          #gamemode,
          #clock {
              padding: 5px 10px;
              margin: 5px 2.5px 8px 2.5px;
              background-color: #${base01};
              /* border: 1px solid #${base03}; */
              /* border-radius: 6px; */
              border: 0px;
              color: #${base05};
              transition-property: color;
              transition-duration: 0.5s;
          }

          #network.disabled,
          #network.disconnected,
          #bluetooth.disabled,
          #bluetooth.off,
          #wireplumber.muted {
              color: #${base03};
          }

          #custom-nixos-icon {
              color: #${base0C};
              margin-left: 5px;
          }

          #cpu,
          #temperature,
          #memory,
          #custom-tmpfs,
          #disk {
              min-width: 60px;
          }

          #network {
              min-width: 200px;
          }

          #clock {
              min-width: 240px;
          }

          #cpu,
          #temperature {
              color: #${base08};
          }

          #memory {
              color: #${base09};
          }

          #custom-tmpfs,
          #disk {
              color: #${base0A};
          }

          #network {
              color: #${base0B};
          }

          #bluetooth {
              color: #${base0C};
          }

          #upower {
              color: #${base0C};
          }

          #wireplumber,
          #battery,
          #backlight,
          #power-profiles-daemon {
              color: #${base0E};
          }

          #gamemode {
              color: #${base05};
          }

          #clock {
              color: #${base05};
              margin-right: 5px;
          }
        '';
        extra_style = config.kappeh.desktop.waybar.extra_style;
      in (
        lib.concatStringsSep "\n" [ base_style extra_style ]
      );
    };
  };
}

