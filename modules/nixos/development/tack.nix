{ config, lib, ... }: {
  options.kappeh.development.tack.enable = lib.mkEnableOption "Enable tack";

  config = lib.mkIf config.kappeh.development.tack.enable {
    programs.tack.enable = true;
  };
}
