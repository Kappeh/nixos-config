{ config, lib, pkgs, ... }: {
  options.kappeh.services.ollama.enable = lib.mkEnableOption "Enable Ollama";

  config = lib.mkIf config.kappeh.services.ollama.enable {
    home.persistence."/persist".directories = [ ".ollama" ];

    programs.opencode.enable = true;

    services.ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;

      host = "127.0.0.1";
      port = 11434;
      acceleration = "vulkan";

      environmentVariables = {
        OLLAMA_CONTEXT_LENGTH = "64000";
      };
    };
  };
}

