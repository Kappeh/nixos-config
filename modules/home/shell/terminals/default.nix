{ config, lib, pkgs, ... }: {
  imports = [
    ./alacritty.nix
    ./ghostty/default.nix
    ./kitty.nix
  ];

  options.kappeh.shell.terminals.enable = lib.mkEnableOption "Enable terminal emulators";

  config = {
    # TODO find a better way to do this
    home.sessionVariables.XDG_TERMINAL = "${pkgs.ghostty}/bin/ghostty";

    kappeh.shell.terminals = with config.kappeh.shell; {
      alacritty.enable = lib.mkDefault terminals.enable;
      ghostty.enable = lib.mkDefault terminals.enable;
      kitty.enable = lib.mkDefault terminals.enable;
    };
  };
}

