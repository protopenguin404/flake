# modules/nixvim/languages/nix.nix
{ ... }:
{
  plugins = {
    lsp.servers.nil_ls.enable = true;
    conform-nvim = {
      enable = true;
      settings.formatters_by_ft.nix = [ "nixfmt" ];
    };
  };
}
