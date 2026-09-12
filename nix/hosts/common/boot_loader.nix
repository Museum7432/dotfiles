{ ... }:
{
  boot = {
    loader = {
      limine = {

        enable = true;

        secureBoot = {
          enable = true;
          autoGenerateKeys = true;
        };

        extraConfig = ''
          quiet: yes
          remember_last_entry: yes
        '';

      };

      timeout = 1;
    };

    plymouth = {
      enable = true;
    };
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];


  };
}
