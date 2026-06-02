{
  plugins = {
    guess-indent.enable = true;

    mini = {
      enable = true;
      mockDevIcons = true;
      modules = {
        comment = { };
        pairs = { };
        ai = { };
        surround = {
          mappings = {
            add = "gsa";
            delete = "gsd";
            replace = "gsr";
            find = "gsf";
            find_left = "gsF";
            highlight = "gsh";
            update_n_lines = "gsn";
          };
        };
        indentscope = {
          symbol = "|";
          options.try_as_border = true;
        };
        icons = { };
      };
    };
  };
}
