{
  inputs,
  pkgs,
  ...
}:
let
  pkgs-rocm = import inputs.nixpkgs-rocm {
    system = pkgs.stdenv.hostPlatform.system;
    config.rocmSupport = true;
    config.allowUnfree = true;
  };
  rocmEnv = pkgs-rocm.symlinkJoin {
    name = "rocm-combined";
    paths = with pkgs-rocm.rocmPackages; [
      rocblas
      hipblas
      hipblaslt
      hipfft
      hiprand
      hipsolver
      hipsparse
      miopen
      rccl
      roctracer
      rocprofiler-register
      rocprofiler-sdk
      rocsolver
      clr
    ];
  };
in
{
  # clinfo
  environment.systemPackages = with pkgs; [
    clinfo
  ];
  # hardware.amdgpu.opencl.enable = true;

  # nixpkgs.config.rocmSupport = true;
  hardware.graphics.extraPackages = with pkgs-rocm.rocmPackages; [
    clr
    clr.icd
  ];

  systemd.tmpfiles.rules = [
    "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
  ];

  # need for running rocm on Radeon 780M
  environment.sessionVariables = {
    HSA_OVERRIDE_GFX_VERSION = "11.0.1";
  };
}
