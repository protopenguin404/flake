# Placeholder — fill in after booting the installer ISO on the Dell Precision 5810.
#
# After booting, run:
#   lsblk                    — identify disk device paths
#   disko --mode format ...  — partition using this config
#
# This file is imported by host-precision.nix alongside disko.nixosModules.disko.
{
  disko.devices = {
    disk.main = {
      device = "/dev/sda"; # TODO: verify actual device path
      type = "disk";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            size = "512M";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [
                "fmask=0077"
                "dmask=0077"
              ];
            };
          };
          swap = {
            size = "16G";
            content = {
              type = "swap";
            };
          };
          root = {
            size = "100%";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/";
            };
          };
        };
      };
    };
  };
}
