{
  inputs,
  pkgs,
  ...
}:
{
  # clinfo
  environment.systemPackages = with pkgs; [
    clinfo
  ];
  hardware.amdgpu.opencl.enable = true;

  nixpkgs.config.rocmSupport = true;

  systemd.tmpfiles.rules =
    let
      rocmEnv = pkgs.symlinkJoin {
        name = "rocm-combined";
        paths = with pkgs.rocmPackages; [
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
    [
      "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
    ];

  # need for running rocm on Radeon 780M
  environment.sessionVariables = {
    HSA_OVERRIDE_GFX_VERSION = "11.0.1";
  };
}
