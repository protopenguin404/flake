{
  flake.modules.nixos.hardware-intel =
    { config, lib, ... }:
    {
      # Dell Precision 5810 — Intel Xeon E5 v3/v4 (Haswell/Broadwell-EP)
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

      boot.kernelModules = [
        "kvm-intel" # Intel virtualization
      ];

      boot.kernelParams = [
        "intel_iommu=on" # Intel IOMMU for device passthrough
        "iommu=pt" # Pass-through mode
      ];
    };
}
