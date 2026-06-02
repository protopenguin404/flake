{lib, ...}: {
  options.flake.meta = lib.mkOption {
    type = lib.types.anything;
    description = "Shared constants available to all modules";
  };

  config.flake.meta = {
    owner = {
      username = "anon";
      description = "anon";
      name = "protopenguin404";
      email = "protopenguin404@protonmail.com";
    };
    system = "x86_64-linux";
    stateVersion = {
      nixos = "25.11";
      home = "26.05";
    };
  };
}
