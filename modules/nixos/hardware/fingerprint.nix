{ config, lib, ... }: {
  options.kappeh.hardware.fingerprint.enable = lib.mkEnableOption "Enable fingerprint reading";

  config = lib.mkIf config.kappeh.hardware.fingerprint.enable {
    environment.persistence."/persist/system".directories = [
      "/var/lib/fprint"
    ];
    services.fprintd = {
      enable = true;
      enablePam = true;
    };
  };
}

