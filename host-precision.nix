{ config, inputs, ... }:
let
  nixos = config.flake.modules.nixos;
  meta = config.flake.meta;
in
{
  configurations.nixos.precision.module = {
    imports = [
      inputs.disko.nixosModules.disko
      ./_hardware/precision-initrd.nix
      ./_hardware/precision-disks.nix
      nixos.core
      nixos.hardware-intel
      nixos.nvidia-legacy
      nixos.user
      nixos.xorg-wm
      nixos.style
      nixos.secrets
      nixos.home-manager-precision
      nixos.languages
    ];

    networking.hostName = "precision";
    system.stateVersion = meta.stateVersion.nixos;
    nixpkgs.hostPlatform = meta.system;
  };
}
