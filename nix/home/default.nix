{ ... }: {
  imports = [
    ./agents
    ./editors
    ./vcs.nix
    ./ghostty.nix
  ];

  programs.home-manager = {
    enable = true;
  };

  home.stateVersion = "26.05";
}