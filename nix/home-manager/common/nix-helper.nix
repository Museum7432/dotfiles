{ config, pkgs, ... }:
{
  programs.nh = {
    enable = true;
    flake = "git+file:///home/${config.home.username}/Projects/dotfiles?dir=nix";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };
}
