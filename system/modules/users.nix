{config, pkgs, ... }: {
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users = {
    autumn = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" "video" "render" "kvm" "input" "media"];
      home = "/home/autumn";
      shell = pkgs.zsh;
      packages = with pkgs; [
        tree
      ];
    };
    shadow = {
      isNormalUser = true;
      extraGroups = [ "networkmanager" "video" "render" "kvm" ];
      home = "/home/shadow";
      shell = pkgs.zsh;
    };
  };

}
