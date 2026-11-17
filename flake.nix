{
  description = "A very basic flake";

  inputs = {
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    };

    nixpkgs-unstable = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      nix-darwin,
      home-manager,
    }:
    let
      # Set Git commit hash for darwin-version.
      confRev = { ... }: {
        system.configurationRevision = self.rev or self.dirtyRev or null;
      };
    in
    {
      # packages = builtins.mapAttrs (system: pkgs: {
      #   hello = pkgs.hello;
      #   default = inputs.self.packages.${system}.hello;
      # }) inputs.nixpkgs.legacyPackages;

      darwinConfigurations."hikats-Virtual-Machine" = nix-darwin.lib.darwinSystem {
        modules = [
          confRev
          ./configuration.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users."hikat" = ./home.nix;
          }
        ];
      };

      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
    };
}
