{config, lib, pkgs, ... }:
{
  services.power-profiles-daemon.enable = true;

  environment.persistence."/persist/power_profiles_daemon" = {
    hideMounts = true;
    directories = [
      "/var/lib/power-profiles-daemon"
    ];
  };
}
