{ ... }: {
  programs.emacs = {
    enable = true;
    extraPackages =
      epkgs: with epkgs; [
        auctex
        markdown-mode
        org
        magit
      ];
  };

  services.emacs = {
    enable = true;
    client.enable = true;
  };
}