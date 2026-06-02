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
  flake.modules.nixos.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users.${meta.owner.username} = {
        imports = [
          hm.browser
          hm.shell
          hm.terminal
          hm.dev-tools
          hm.nixvim
          hm.hyprland
          hm.fonts
          hm.gaming
          hm.session
          hm.secrets
          hm.office
          hm.zsa
          hm.recording
          hm.languages
        ];

        home.stateVersion = meta.stateVersion.home;
      };
    };
  };
}
