{
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/fc301315-5298-4276-9ea4-b5b774ef1114";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/B519-9901";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/9c75c418-0833-4adc-879d-eadbb1a013b4"; }
  ];
}
