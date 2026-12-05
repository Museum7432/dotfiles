{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    zsh
    wget
    vim
    fastfetch
    htop
    git
    ncdu
    compsize
    lnav
    pciutils
    usbutils
    tree
    just
    vulkan-tools

    nil
    nixd
    unzip
    ffmpeg

    clang-tools
    clang
    cmake
  ];
}
