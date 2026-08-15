{
  description = "A simple NixOS flake";

  inputs = {
    # Stable channel for the OS
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Unstable channel for frequently-updated packages (npm, pi, etc.)
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # home-manager, used for managing user configuration
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, home-manager, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.users.Kazusa = import ./home.nix;
          home-manager.extraSpecialArgs = inputs // {
            unstable = nixpkgs-unstable.legacyPackages.x86_64-linux;
          };
        }
      ];

      specialArgs = {
        unstable = nixpkgs-unstable.legacyPackages.x86_64-linux;
      };
    };
  };
}
