{
  description = "Laptop Configuration";

  inputs = {
    prismlauncher.url = "github:PrismLauncher/PrismLauncher/ce0a730531453c271b9aff19d8481fbd946a8f0c";
    obsidian.url = "github:NixOS/nixpkgs/bd3be15c1ab9b9cb5049ccf45df2c93d00fae14f";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, noctalia, prismlauncher, obsidian, ... }:
  {
	nixosConfigurations = {
      tardis = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs prismlauncher obsidian; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.doc = import ./home.nix;
          }
        ];
      };
    };
  };
}
