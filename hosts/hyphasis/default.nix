{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../profiles/gaming.nix
    ../../modules/nixos/sudo-yubikey.nix
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  # Keep firmware and Mesa graphics available independently of the desktop profile.
  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  environment.systemPackages = [ pkgs.nvtopPackages.amd ];

  # One power policy manager: Plasma profiles and per-game performance holds.
  services.power-profiles-daemon.enable = true;

  networking.hostName = "hyphasis";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  users.users.adam = {
    isNormalUser = true;
    description = "Adam";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = [ pkgs.kdePackages.kate ];
  };

  hjem.users.adam = import ../../home/adam.nix;

  # Use a stable enrollment ID independent of the runtime hostname.
  security.pam.u2f.settings = {
    origin = "pam://hyphasis";
    appid = "pam://hyphasis";
  };

  nixpkgs.config.allowUnfree = true;

  # First-installed release; this is not the nixpkgs channel selector.
  system.stateVersion = "26.05";
}
