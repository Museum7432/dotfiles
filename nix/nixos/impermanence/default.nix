{ ... }:
{
  imports = [
    ./warp_vpn.nix
    ./flatpak.nix
    ./sbctl.nix
    ./upower.nix
    ./steam.nix
    ./power_profile_deamon.nix
  ];

  # the basics for booting
  environment.persistence."/persist/system" = {
    hideMounts = true;
    directories = [
      # retains just the journal
      {
        directory = "/var/log/journal";
        user = "root";
        group = "systemd-journal";
        mode = "2755";
      }

      "/var/lib/bluetooth"
      "/var/lib/nixos"

      "/var/lib/systemd/coredump"
      "/var/lib/systemd/timers"

      "/etc/NetworkManager/system-connections"
      "/var/lib/NetworkManager"

      {
        directory = "/var/lib/colord";
        user = "colord";
        group = "colord";
        mode = "u=rwx,g=rx,o=";
      }

    ];
    files = [
      "/etc/machine-id"
      # { file = "/etc/nix/id_rsa"; parentDirectory = { mode = "u=rwx,g=,o="; }; }
    ];
  };

  # no sudo lecture
  security.sudo.extraConfig = ''
    Defaults lecture = never
  '';

  services.journald.settings.Journal = {
    SystemMaxUse = "300M";
    MaxRetentionSec = "1month";
  };
}
