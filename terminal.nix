{
  plugins.toggleterm = {
    enable = true;
    settings = {
      direction = "horizontal";
      size = 15;
      shell = "fish";
      shade_terminals = true;
      shading_factor = 2;
      open_mapping.__raw = "[[<C-s>]]";
      float_opts = {
        border = "curved";
        width = 120;
        height = 30;
      };
    };
  };
 }
