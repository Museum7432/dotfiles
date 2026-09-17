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
  ];

  system.stateVersion = "26.05";
  # generic hostname
  networking.hostName = "test";

  time.timeZone = "Asia/Bangkok";

  boot.kernelParams = [ "cfg80211.ieee80211_regdom=VN" ];

  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # we don't need this on a laptop
  systemd.services.NetworkManager-wait-online.enable = false;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_cachyos-lto-znver4;

}
