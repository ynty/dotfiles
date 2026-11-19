{ ... }:
let
  commitUserName = "tng072";
  commitUserEmail = "tn072g@outlook.com";
in
{
  home.stateVersion = "26.05";

  programs.home-manager = {
    enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = commitUserName;
        email = commitUserEmail;
      };
    };
  };

  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = commitUserName;
        email = commitUserEmail;
      };
    };
  };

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

  programs.opencode = {
    enable = true;
  };

  programs.codex = {
    enable = true;
  };

  programs.pi-coding-agent = {
    enable = true;
  };
}
