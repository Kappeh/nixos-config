{ config, lib, ... }: {
  options.kappeh.desktop.profile = lib.mkOption {
    type = (lib.types.enum [ "default" "compact" ]);
    default = "default";
  };

  config = lib.mkIf (config.kappeh.desktop.profile == "compact") {
    wayland.windowManager.hyprland.extraLuaFiles."profile_compact.lua" = {
      content = ./compact/hyprland.lua;
      autoLoad = true;
    };
    kappeh.desktop.waybar.extra_style = builtins.readFile ./compact/waybar.css;
  };
}

