{
  imports = [
    ./applications/default.nix
    ./audio/default.nix
    ./communication/default.nix
    ./desktop/default.nix
    ./development/default.nix
    ./gaming/default.nix
    ./hardware/default.nix
    ./media/default.nix
    ./networking/default.nix
    ./security/default.nix
    ./services/default.nix
    ./shell/default.nix
    ./storage/default.nix
  ];

  home.enableNixpkgsReleaseCheck = false;
}

