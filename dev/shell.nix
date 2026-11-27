{ pkgs, devPkgs }:

pkgs.mkShell {
  packages =
    (with pkgs; [
      # Hardware inventory and diagnostics, also usable without the gaming profile.
      pciutils
      usbutils
      ethtool
      iw
      alsa-utils
      v4l-utils
      lm_sensors
      mesa-demos
      vulkan-tools
      libva-utils

      # Security key enrollment and diagnostics.
      pam_u2f
      libfido2
    ])
    ++ (with devPkgs; [
      # AI coding agent
      pi-coding-agent

      # Nix development
      nixfmt
      nil
      statix
      deadnix
      nix-output-monitor
      nix-tree
      nix-diff

      # General development
      git
      gh
      ripgrep
      fd
      jq
      yq-go
      curl
      wget
      tree
      nodejs
      python3
    ]);

  shellHook = ''
    echo "NixOS Agentic Development Environment"
    echo "Run 'pi' to start your coding agent."
  '';
}
