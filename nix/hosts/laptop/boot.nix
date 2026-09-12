{ ... }:
{

  imports = [
    ../common/boot_loader.nix
  ];

  fileSystems."/nix".neededForBoot = true;
  fileSystems."/home/arch".neededForBoot = true;
  fileSystems."/persist".neededForBoot = true;
  fileSystems."/".neededForBoot = true;

  # # secure boot
  # boot.loader.limine.enable = true;
  # boot.loader.limine.secureBoot = {
  #   enable = true;
  #   autoGenerateKeys = true;
  # };

  # boot.loader.timeout = 1;
  # boot.loader.limine.extraConfig = ''
  #   quiet: yes
  #   remember_last_entry: yes
  # '';

}
