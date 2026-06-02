{ config, ... }:
let
  meta = config.flake.meta;
in
{
  flake.modules.nixos.user =
    { pkgs, ... }:
    {
      users = {
        defaultUserShell = pkgs.fish;
        users.${meta.owner.username} = {
          isNormalUser = true;
          description = meta.owner.description;
          extraGroups = [
            "video"
            "networkmanager"
            "wheel"
          ];
          packages = with pkgs; [ fish ];
        };
      };
      programs.fish.enable = true;
    };
}
