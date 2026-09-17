{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.steam = {
    enable = true;
    # remotePlay.open = true;
    # dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
    extraCompatPackages = [
      # proton-ge-bin
      inputs.nixpkgs-unstable.legacyPackages.x86_64-linux.proton-ge-bin
      pkgs.mangohud
    ];
  };

  programs.gamemode = {
    enable = true;
    settings.gpu = {
      apply_gpu_optimisations = "accept-responsibility";
      # amd_performance_level = "high";
    };
  };

  programs.gamescope = {
    enable = true;
    capSysNice = false;
  };

  environment.persistence."/persist/steam" = {
    hideMounts = true;
    users.arch = {
      directories = [
        ".steam"
        ".local/share/Steam"
        ".local/share/vulkan"
      ];
    };
  };
}
