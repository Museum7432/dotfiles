{ ... }:
{
  imports = [
    ../common/boot_loader.nix
  ];

  fileSystems."/nix".neededForBoot = true;
  fileSystems."/home/arch".neededForBoot = true;
  fileSystems."/".neededForBoot = true;

}
