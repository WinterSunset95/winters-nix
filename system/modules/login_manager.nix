{ pkgs, config, ... }: 
let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "black_hole";  # or any other theme
  });
in
{
  # Handle lid switch
  services.logind.settings.Login = {
    HandleLidSwitch = "lock";
    HandleLidSwitchExternalPower = "lock";
    HandleLidSwitchDocked = "ignore";
  };

  # Login Manager
  environment.systemPackages = [ sddm-astronaut ];
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia # Required for video backgrounds/audio
      kdePackages.qtsvg
      sddm-astronaut
    ];
    theme = "sddm-astronaut-theme";
  };
}
