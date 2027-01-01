{ lib, ... }: {
  options.kappeh.desktop.profile = lib.mkOption {
    type = (lib.types.enum [ "default" "compact" ]);
    default = "default";
  };
}

