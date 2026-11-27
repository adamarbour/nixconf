{
  imports = [
    ../modules/nixos/nix-defaults.nix
    ../modules/nixos/plasma.nix
    ../modules/nixos/desktop-audio.nix
    ../modules/nixos/printing.nix
  ];

  programs.firefox.enable = true;
}
