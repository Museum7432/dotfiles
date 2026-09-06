{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.gwenview
  ];

  home.persistence."/persist/gwenview" = {
    files = [
      # kde apps use atomic write to write the config (aka mv into place)
      # but if this files is a bind-mounted file, this will fail (renaming over it will fail)
      { file = ".config/gwenviewrc"; method = "symlink";}
    ];
  };
}
