{ pkgs, config, ... }: {

  networking.hostName = "trix"; # Define your hostname.
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Tailscale
  services.tailscale.enable = true;
  services.openssh = {
    enable = true;

    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "yes";
    };
  };

  environment.systemPackages = with pkgs; [
    inetutils
  ];

  networking.extraHosts = ''
  # --- HTB boxes ---
  10.129.28.5         cap.htb
  10.129.29.31        aegis.korvia.htb
  '';

}
