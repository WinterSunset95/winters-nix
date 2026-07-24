
{ config, pkgs, ... }: {
  # Gtk apps rely on dconf to save their settings
  programs.dconf.enable = true;
  # xfconf required for xfce
  programs.xfconf.enable = true;

  # GUI sudo
  security.polkit.enable = true;
  # Secrets store
  services.gnome.gnome-keyring.enable = true;
  # For stuff like mounting and tumbnailing
  services.gvfs.enable = true;
  services.tumbler.enable = true;


  # Configure x11
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
    };
    windowManager = {
      awesome = {
        enable = true;
      };
      openbox = {
        enable = true;
      };
    };
    desktopManager = {
      xfce = {
        enable = true;
        enableScreensaver = true;
        enableWaylandSession = false;
      };
    };
  };

  programs.niri.enable = true;
}
