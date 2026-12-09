{ ... }: {
  services.tailscale = {
    enable = true;
  };

  # GUI App on macOS: 
  # environment.systemPackages = [ pkgs.tailscale-gui ];
}