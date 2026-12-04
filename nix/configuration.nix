{ pkgs, lib, ... }: {
  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
    tmux
    tree
    fastfetch
    neovim
    tailscale-gui
  ];

  users.users."hikat" = {
    uid = 501;
    home = "/Users/hikat";
    # description = "hikat";
    shell = pkgs.bash;
  };

  users.knownUsers = [ "hikat" ];

  system.primaryUser = "hikat";

  environment.shells = with pkgs; [
    zsh
    bash
  ];

  nix = {
    package = pkgs.lix;
    settings = {
      experimental-features = "nix-command flakes";
      trusted-users = [ "hikat" ];
      substituters = [
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.nixos.org"
      ];
      # trusted-public-keys = [ ];
    };
  };

  # Enable alternative shell support in nix-darwin.
  # programs.fish.enable = true;
  programs.zsh.enable = true;
  programs.bash.enable = true;

  # services.tailscale = {
  #   enable = true;
  # };

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 7;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "chatgpt"
      "tailscale-gui"
    ];

}
