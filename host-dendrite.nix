{ config, ... }:
let
  nixos = config.flake.modules.nixos;
  meta = config.flake.meta;
in
{
  configurations.nixos.dendrite.module = {
    imports = [
      ./_hardware/dendrite-initrd.nix
      ./_hardware/dendrite-disks.nix
      nixos.core
      nixos.hardware-amd
      nixos.nvidia
      nixos.user
      nixos.hyprland
      nixos.style
      nixos.session
      nixos.gaming
      nixos.zsa
      nixos.secrets
      nixos.office
      nixos.vpn
      nixos.home-manager
      nixos.recording
      nixos.languages
    ];

    networking.hostName = "dendrite";
    system.stateVersion = meta.stateVersion.nixos;
    nixpkgs.hostPlatform = meta.system;
  };
}
