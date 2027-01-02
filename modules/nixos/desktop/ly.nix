{ config, lib, ... }: {
  config = lib.mkIf config.kappeh.desktop.enable {
    environment.persistence."/persist/system".directories = [
      "/etc/ly"
    ];
    services.displayManager.ly = {
      enable = true;
      x11Support = false;
      settings = with config.lib.stylix.colors; {
        animation = "matrix"; # cmatrix
        animation_frame_delay = 5;
        animation_timeout_sec = 0; # run forever
        brightness_down_key = "F7";
        brightness_up_key = "F8";
        full_color = true;
        cmatrix_fg = "0x00${base02}";
        cmatrix_head_col = "0x01${base07}";
        error_bg = "0x00${base00}";
        error_fg = "0x01${base08}";
        fg = "0x00${base07}";
        bg = "0x00${base00}";
      };
    };
  };
}

