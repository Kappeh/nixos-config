{
  config = {
    networking = {
      hostName = "neri";

      # Enable wake-on-lan
      interfaces.enp3s0.wakeOnLan.enable = true;
      firewall.allowedUDPPorts = [ 9 ];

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
    };

    systemd.network = {
      enable = true;
      networks."10-ethernet" = {
        enable = true;
        matchConfig.Name = "enp3s0";
        networkConfig = {
          DHCP = "no";
          Address = "10.20.69.69/16";
          Gateway = "10.20.0.1";
          DNS = "10.0.1.104";
        };
      };
    };

    # kappeh.networking.wireguard.wg0.enable = true;
  };
}

