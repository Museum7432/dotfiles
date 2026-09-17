{ config, pkgs, ... }:
{
  programs.nh = {
    enable = true;
    flake = "git+file:///home/arch/Projects/dotfiles?dir=nix";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };

  nix.gc.automatic = false;
  nix.optimise.automatic = true;
}
