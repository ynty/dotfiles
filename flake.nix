{
  description = "A very basic flake";

  # the nixConfig here only affects the flake itself, not the system configuration!
  nixConfig = {
    # override the default substituters
    substituters = [
      # cache mirror located in China
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://mirror.sjtu.edu.cn/nix-channels/store"

      "https://cache.nixos.org"

      # nix community's cache server
      # "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      # nix community's cache server public key
      # "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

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
          ./configuration.nix
          confRev
        ];
      };

      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
    };
}
