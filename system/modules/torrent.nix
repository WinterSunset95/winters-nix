{ pkgs, ... }: {
  services.qbittorrent = {
    enable = true;
    openFirewall = true;
    user = "autumn";
    group = "media";
    webuiPort = 8080;
    torrentingPort = 6881;
  };
}
