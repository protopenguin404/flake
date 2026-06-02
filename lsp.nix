# modules/nixvim/lsp.nix
{ ... }:
{
  plugins.lsp = {
    enable = true;
    servers = {
      nil_ls.enable = true;
      lua_ls.enable = true;
    };
    keymaps = {
      lspBuf = {
        gd = "definition";
        gr = "references";
        K = "hover";
        "<leader>rn" = "rename";
        "<leader>ca" = "code_action";
      };
    };
  };
}
