{ inputs, ... }:
{
  flake.modules = {
    nixos.languages =
      { ... }:
      {
        nixpkgs.overlays = [ inputs.fenix.overlays.default ];
      };

    homeManager.languages =
      { pkgs, ... }:
      {
        home.packages = import ./_languages/rust.nix { inherit pkgs; };
      };
  };
}
