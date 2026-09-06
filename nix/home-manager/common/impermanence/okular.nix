{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.okular
  ];

  home.persistence."/persist/okular" = {
    files = [
      { file = ".config/okularpartrc"; method = "symlink";}
      { file = ".config/okularrc"; method = "symlink";}
      { file = ".config/okular-generator-popplerrc"; method = "symlink";}
    ];
  };

}
