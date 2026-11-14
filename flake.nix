{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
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
    }:
    {
      # packages = builtins.mapAttrs (system: pkgs: {
      #   hello = pkgs.hello;
      #   default = inputs.self.packages.${system}.hello;
      # }) inputs.nixpkgs.legacyPackages;

      darwinConfigurations."hikats-Virtual-Machine" = nix-darwin.lib.darwinSystem {
        modules = [ ./configuration.nix ];
      };

      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
    };
}
