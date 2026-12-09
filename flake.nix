{
  description = "A very basic flake";

  inputs = {
    nixpkgs-stable = {
      url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    };

    nixpkgs = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-stable,
      nix-darwin,
      home-manager,
      rex,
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
          ./nix/configuration.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users."hikat" = ./nix/home.nix;
          }
        ];

        specialArgs = { inherit rex; };
      };

      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
    };
}
