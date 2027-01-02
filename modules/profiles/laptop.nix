{
  imports = [
    ../nixos/default.nix
  ];

  config.kappeh = {
    applications.enable = true;
    audio.enable = true;
    communication = {
      enable = true;
      discord.enable = false;
    };
    core.lanzaboote = {
      enable = true;
      excludeMicrosoftKeys = true;
    };
    desktop = {
      enable = true;
      animations.enable = false;
      profile = "compact";
      waybar.fixed_center = false;
    };
    development.enable = true;
    gaming = {
      enable = true;
      r2modman.enable = false;
      supertuxkart.enable = false;
    };
    hardware = {
      bluetooth.enable = true;
      intel.enable = true;
      libinput.enable = true;
      opengl.enable = true;
      upower.enable = true;
      zswap.enable = true;
    };
    media = {
      cava.enable = true;
      easyeffects.enable = true;
      feh.enable = true;
      feishin.enable = true;
      gimp.enable = true;
      krita.enable = true;
      picard.enable = true;
      vlc.enable = true;
    };
    networking.enable = true;
    security.enable = true;
    services.enable = true;
    shell = {
      enable = true;
      scripts.fs_diff.enable = true;
    };
    storage.enable = true;
  };
}

