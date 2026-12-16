{ config, lib, ... }: {
  options.kappeh.gaming.steam.enable = lib.mkEnableOption "Enable Steam";

  config = lib.mkIf config.kappeh.gaming.steam.enable {
    hardware.graphics.enable32Bit = true;
  };
}

