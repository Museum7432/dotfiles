{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    vlc
  ];

  home.persistence."/persist/vlc" = {
    directories = [
      ".config/vlc"
    ];
  };

}
