{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      unstable,
      hjem,
      ...
    }:
    let
      devSystem = "x86_64-linux";
    in
    {
      nixosConfigurations.hyphasis = nixpkgs.lib.nixosSystem {
        modules = [
          hjem.nixosModules.default
          ./hosts/hyphasis
        ];
      };

      devShells.${devSystem}.default = import ./dev/shell.nix {
        pkgs = import nixpkgs { system = devSystem; };
        devPkgs = import unstable { system = devSystem; };
      };
    };
}
