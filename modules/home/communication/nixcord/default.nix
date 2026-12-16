{ config, lib, ... }: {
  options.kappeh.communication.nixcord.enable = lib.mkEnableOption "Enable Nixcord";

  config = lib.mkIf config.kappeh.communication.nixcord.enable {
    home.persistence."/persist".directories = [
      ".config/discord"
      ".config/Vencord/settings"
    ];

    stylix.targets.nixcord.extraCss = builtins.readFile ./extra.css;

    programs.nixcord = {
      enable = true;

      # Package maintainers forgot to set a default value
      discord.equicord.enable = false;

      discord.electron = {
        enable = true;
        clientMod = "vencord";
      };
    };
  };
}

