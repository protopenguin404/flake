{
  flake.modules.nixos.hardware-amd =
    { config, lib, ... }:
    {
      # AMD Ryzen 9 9950X (Zen 5) — CPU microcode updates
      hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

      boot.kernelModules = [
        "kvm-amd" # AMD virtualization
        "zenpower" # Enhanced Zen thermal/power sensors (replaces k10temp)
      ];

      boot.kernelParams = [
        "amd_iommu=on" # AMD IOMMU for device passthrough
        "iommu=pt" # Pass-through mode
        "amd_pstate=active" # EPP frequency scaling (kernel 6.3+)
      ];

      # zenpower replaces k10temp for richer sensor data
      boot.blacklistedKernelModules = [ "k10temp" ];
      boot.extraModulePackages = [ config.boot.kernelPackages.zenpower ];
    };
}
