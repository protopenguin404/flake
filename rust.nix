# modules/nixvim/languages/rust.nix
{ ... }:
{
  plugins = {
    lsp.servers = {
      rust_analyzer = {
        enable = true;
        installCargo = false;
        installRustc = false;
        settings = {
          checkOnSave.command = "clippy";
        };
      };
    };
    conform-nvim = {
      enable = true;
      settings.formatters_by_ft.rust = [ "rustfmt" ];
    };
  };
}
