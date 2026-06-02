{
  config,
  inputs,
  lib,
  ...
}:
let
  nixos = config.flake.modules.nixos;
  meta = config.flake.meta;
in
{
  configurations.iso.installer.module =
    {
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
        nixos.core
        nixos.user
      ];

      networking.hostName = "nixos-installer";
      system.stateVersion = meta.stateVersion.nixos;
      nixpkgs.hostPlatform = meta.system;

      # Tools available in the live environment
      environment.systemPackages = with pkgs; [
        disko
        git
        vim
        parted
        gptfdisk
      ];

      # Build: nix build .#nixosConfigurations.installer.config.system.build.isoImage
      # Write: dd if=result/iso/nixos-*.iso of=/dev/sdX bs=4M status=progress
      image.baseName = lib.mkForce "nixos-dendrite-installer";
    };
}
