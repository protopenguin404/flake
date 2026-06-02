{
  config,
  inputs,
  ...
}:
let
  meta = config.flake.meta;
in
{
  flake.modules = {
    nixos.secrets =
      { pkgs, ... }:
      {
        imports = [ inputs.sops-nix.nixosModules.sops ];

        # sops-nix — secrets decrypted at activation time to /run/secrets/
        sops.age.keyFile = "/home/${meta.owner.username}/.config/sops/age/keys.txt";

        # Secret Service D-Bus provider (required by protonmail-bridge)
        services.gnome.gnome-keyring.enable = true;
        security.pam.services.login.enableGnomeKeyring = true;

        environment.systemPackages = with pkgs; [
          sops
          age
        ];
      };

    homeManager.secrets =
      { pkgs, ... }:
      {
        # GPG — encryption backend for pass
        programs.gpg.enable = true;
        services.gpg-agent = {
          enable = true;
          pinentry.package = pkgs.pinentry-curses;
        };

        # pass — user-facing password management
        programs.password-store.enable = true;
      };
  };
}
