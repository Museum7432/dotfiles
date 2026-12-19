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
        '';

      };

      timeout = 1;
    };

    plymouth = {
      enable = true;
    };
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

  };
}
