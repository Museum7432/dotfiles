{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = [
    (pkgs.buildFHSEnv {
      name = "pixi";
      runScript = "pixi";
      targetPkgs =
        pkgs: with pkgs; [
          pixi
          git
          gcc
          binutils
          zlib
          zstd
          openssl
          curl
          libdrm
          numactl
          elfutils
          libxml2
        ];

      # for rocm
      profile = ''
        export LD_LIBRARY_PATH=/opt/rocm/lib:$LD_LIBRARY_PATH
        export ROCM_PATH=/opt/rocm
        export LLVM_PATH=/opt/rocm/llvm
      '';
    })
  ];

  home.sessionVariables.PIXI_CACHE_DIR = "${config.home.homeDirectory}/.cache/rattler";

  home.persistence."/persist/pixi" = {
    directories = [
      ".pixi"
      ".config/pixi"
    ];
  };
}
