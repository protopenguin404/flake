{
  config,
  inputs,
  ...
}:
let
  meta = config.flake.meta;
  hm = config.flake.modules.homeManager;
in
{
  flake.modules.nixos.home-manager-precision = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users.${meta.owner.username} = {
        imports = [
          hm.shell
          hm.terminal
          hm.dev-tools
          hm.nixvim
          hm.fonts
          hm.xorg-wm
          hm.secrets
          hm.languages
        ];

        home.stateVersion = meta.stateVersion.home;
      };
    };
  };
}
