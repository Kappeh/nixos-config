{ config, lib, pkgs, ... }: {
  options.kappeh.shell.terminals.ghostty.enable = lib.mkEnableOption "Enable Ghostty";

  config = lib.mkIf config.kappeh.shell.terminals.ghostty.enable {
    programs.ghostty = let
      cursor_sweep = pkgs.writeText "cursor_sweep.glsl" (builtins.readFile ./cursor_sweep.glsl);
    in{
      enable = true;

      enableBashIntegration = true;
      enableZshIntegration = true;

      settings = {
        font-size = 12;

        window-padding-x = 10;
        window-padding-y = 10;

        resize-overlay = "never";
        confirm-close-surface = false;
        copy-on-select = false;
        selection-clear-on-copy = false;
        selection-clear-on-typing = false;
        app-notifications = false;

        keybind = [];

        custom-shader = "${cursor_sweep}";

        auto-update = "off";
      };

      systemd.enable = true;
    };
  };
}

