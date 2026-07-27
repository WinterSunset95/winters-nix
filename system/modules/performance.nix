{ pkgs, config, ... }: {
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  hardware.intel-gpu-tools.enable = true;

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];
  boot.kernel.sysctl."vm.swappiness" = 10;

  systemd.coredump.enable = false;

  services.earlyoom = {
    enable = true;
    freeMemKillThreshold = 5;
    freeSwapThreshold = 10;
    extraArgs = [
      "--prefer '^qutebrowser$'"
      "--avoid '^niri$|^kitty$|^sshd$'"
    ];
  };

  systemd.services.nix-daemon.serviceConfig = {
    MemoryMax = "16G";
    MemoryHigh = "14G";
  };

  nix.settings = {
    cores = 2;
    max-jobs = 1;
  };
  
  nix.daemonCPUSchedPolicy = "idle";
  nix.daemonIOSchedClass = "idle";
}
