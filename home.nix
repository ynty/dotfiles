{ ... }: {
  home.stateVersion = "26.05";

  programs.home-manager = {
    enable = true;
  };

  programs.git = {
    enable = true;
  };

  programs.jujutsu = {
    enable = true;
  };

  programs.emacs = {
    enable = true;
  };

  services.emacs = {
    enable = true;
    client.enable = true;
  };
}
