{ pkgs, ... }:

{
  programs = {
    # The Steam module enables 32-bit graphics/audio and controller udev rules.
    steam = {
      enable = true;
      extraPackages = [
        pkgs.gamescope
        pkgs.mangohud
      ];
      remotePlay.openFirewall = false;
      dedicatedServer.openFirewall = false;
      localNetworkGameTransfers.openFirewall = false;
    };

    gamescope.enable = true;

    gamemode = {
      enable = true;
      # Do not add users to the gamemode group: it grants access to tuning helpers.
      enableRenice = false;
      settings = {
        general = {
          softrealtime = "off";
          renice = 0;
          ioprio = "off";
          inhibit_screensaver = 0;
          disable_splitlock = 0;
        };
        cpu = {
          park_cores = "no";
          pin_cores = "no";
        };
      };
    };
  };

  environment.systemPackages = with pkgs; [
    heroic
    lutris
    protonplus
    mangohud
    wineWow64Packages.stable
    winetricks

    # LACT runs in embedded monitoring mode without its privileged daemon.
    lact
    mission-center
    btop
    vulkan-tools
    mesa-demos
    lm_sensors
  ];
}
