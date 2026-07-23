{ pkgs, config, ... }: {
  services.upower.enable = true;
  services.tuned.enable = true;
}
