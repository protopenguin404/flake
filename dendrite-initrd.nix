{ modulesPath, ... }:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # NOTE: These modules were carried from the original hardware-configuration.nix
  # which was generated on an Intel system. They are generic bus/storage drivers
  # that work fine on AMD. For a more precise list, run:
  #   nixos-generate-config --show-hardware-config
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "xhci_pci_renesas"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];
}
