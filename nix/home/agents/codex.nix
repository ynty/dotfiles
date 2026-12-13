{ pkgs, ... }: {
  # Codex TUI App
  programs.codex = {
    enable = true;
  };

  # Codex GUI App (ChatGPT)
  home.packages = [ pkgs.chatgpt pkgs.cc-switch ];
}
