{ pkgs, config, ... }: {
  hardware.intel-gpu-tools.enable = true;

  environment.systemPackages = with pkgs; [
    pciutils
    usbutils
    btrfs-progs
    cryptsetup
    parted
    gparted
    powertop
    fastfetch
    jq
  ];

  powerManagement = {
    enable = true;
    powertop.enable = true;
  };
  services.lvm.enable = true;
}
