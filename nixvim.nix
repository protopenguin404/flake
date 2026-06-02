{ inputs, ... }:
{
  flake.modules.homeManager.nixvim =
    { pkgs, config, ... }:
    {
      imports = [ inputs.nixvim.homeModules.nixvim ];

      programs.nixvim = {
        enable = true;
        imports = [
          ./_nixvim/appearance.nix
          ./_nixvim/completion.nix
          ./_nixvim/editing.nix
          ./_nixvim/keymaps.nix
          ./_nixvim/lsp.nix
          ./_nixvim/navigation.nix
          ./_nixvim/opts.nix
          ./_nixvim/terminal.nix
          ./_nixvim/treesitter.nix
          ./_nixvim/languages/nix.nix
          ./_nixvim/languages/rust.nix
        ];
      };
    };
}
