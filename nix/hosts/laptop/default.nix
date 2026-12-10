{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./hardware.nix
    ./disko.nix
    ./boot.nix

    (import ../common/limits.nix { username = "arch"; })
    ../common/only_hibernation.nix
    ../common/rocm.nix
    ../common/ddcci.nix
  ];

  system.stateVersion = "26.05";
  # generic hostname for privacy
  networking.hostName = "laptop";

  time.timeZone = "Asia/Bangkok";

  boot.kernelParams = [
    "cfg80211.ieee80211_regdom=VN"
    "amd_pstate=active"
  ];

  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # amdgpu
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.amdgpu.initrd.enable = true;

  # we don't need this on a laptop
  systemd.services.NetworkManager-wait-online.enable = false;

  # don't broadcast hostname
  networking.networkmanager.connectionConfig = {
    "ipv4.dhcp-send-hostname" = false;
    "ipv6.dhcp-send-hostname" = false;
  };
  networking.networkmanager.wifi.macAddress = "random";

  boot.kernelPackages = pkgs.linuxPackages_cachyos-lto-znver4;
  zramSwap.enable = true;

  # external drive for steam games
  fileSystems."/mnt/external" = {
    device = "/dev/disk/by-label/external";
    fsType = "btrfs";
    options = [
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=10min"
      "x-systemd.device-timeout=5s"
      "noatime"
      "compress=zstd"
    ];
  };
}
