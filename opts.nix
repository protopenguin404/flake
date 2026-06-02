{
  opts = {
    number = true;
    relativenumber = true;
    shiftwidth = 2;
    softtabstop = 2;
    tabstop = 2;
    expandtab = true;
    smartindent = true;
    wrap = false;
    signcolumn = "yes";
    cursorline = true;
    termguicolors = true;
    scrolloff = 8;
    sidescrolloff = 8;
    updatetime = 250;
    timeoutlen = 300;
    splitbelow = true;
    splitright = true;

    # nvim-ufo fold settings
    foldcolumn = "1";
    foldlevel = 99;
    foldlevelstart = 99;
    foldenable = true;
  };

  globals.mapleader = " ";

  clipboard = {
    register = "unnamedplus";
    providers.wl-copy.enable = true;
  };
}
