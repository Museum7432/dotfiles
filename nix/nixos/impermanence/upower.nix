{config, lib, pkgs, ...}:
{
  services.upower.enable = true;
  environment.persistence."/persist/upower" = {
    hideMounts = true;
    directories = [
      "/var/lib/upower"
    ];
  };
}
