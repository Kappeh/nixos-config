{ config, ... }: {
  config = {
    environment.persistence."/persist/system".directories = [
      "/var/lib/iwd"
    ];

    sops.secrets.wg_home = {
      format = "binary";
      sopsFile = ./wg_home;
    };

    networking = {
      hostName = "ciela";

      # Use `iwd`'s internal DHCP client instead
      useDHCP = false;

      wireless.iwd = {
        enable = true;
        settings = {
          General = {
            EnableNetworkConfiguration = true;
            AddressRandomization = "network";
            AddressRandomizationRange = "full";
          };
          Network = {
            EnableIPv6 = true;
            RoutePriorityOffset = 300;
            # Use systemd-resolved as DNS resolver
            NameResolvingService = "systemd";
          };
        };
      };

      wg-quick.interfaces.wg_home = {
        autostart = false;
        type = "wireguard";
        configFile = config.sops.secrets.wg_home.path;
        dns = [ "10.0.1.104" ];
      };
    };
  };
}

