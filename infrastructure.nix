{
  lib,
  config,
  inputs,
  ...
}:
let
  hostConfigType = lib.types.lazyAttrsOf (
    lib.types.submodule {
      options.module = lib.mkOption {
        type = lib.types.deferredModule;
      };
    }
  );
in
{
  imports = [ inputs.flake-parts.flakeModules.modules ];

  options.configurations = {
    nixos = lib.mkOption {
      type = hostConfigType;
      default = { };
      description = "NixOS host configurations to build";
    };

    iso = lib.mkOption {
      type = hostConfigType;
      default = { };
      description = "ISO installer configurations to build";
    };
  };

  config = {
    systems = [ config.flake.meta.system ];

    flake.nixosConfigurations =
      (lib.mapAttrs (
        name: { module }: lib.nixosSystem { modules = [ module ]; }
      ) config.configurations.nixos)
      // (lib.mapAttrs (
        name: { module }: lib.nixosSystem { modules = [ module ]; }
      ) config.configurations.iso);
  };
}
