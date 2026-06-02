{ inputs, ... }:
{
  flake.modules.nixos.style =
    { pkgs, ... }:
    {
      imports = [ inputs.stylix.nixosModules.stylix ];

      stylix = {
        enable = true;
        autoEnable = true;
        polarity = "dark";
        image = ./_data/wallpaper.webp;
        base16Scheme = ./_data/gruvbox.yaml;

        fonts = {
          monospace = {
            name = "Hurmit Nerd Font Mono";
            package = pkgs.nerd-fonts.hurmit;
          };
          sizes.terminal = 13;
        };
      };
    };
}
