{
  plugins = {
    telescope = {
      enable = true;
      extensions.fzf-native.enable = true;
      settings.defaults = {
        file_ignore_patterns = [
          "node_modules"
          ".git/"
          "target/"
          "build/"
          "result"
        ];
        layout_strategy = "horizontal";
        layout_config = {
          horizontal.preview_width = 0.55;
          width = 0.87;
          height = 0.80;
        };
      };
    };

    flash = {
      enable = true;
      settings = {
        modes = {
          char = {
            enabled = true;
            multi_line = false;
          };
          search = {
            enabled = true;
          };
          treesitter = {
            labels = "abcdefghijklmnopqrstuvwxyz";
          };
        };
        label = {
          rainbow = {
            enabled = true;
            shade = 5;
          };
        };
      };
    };

    harpoon = {
      enable = true;
      enableTelescope = true;
    };

    aerial = {
      enable = true;
      settings = {
        backends = [
          "treesitter"
          "lsp"
        ];
        layout = {
          min_width = 30;
          default_direction = "right";
        };
        show_guides = true;
        filter_kind = false;
      };
    };

    oil = {
      enable = true;
      settings = {
        win_options = {
          signcolumn = "yes:2";
        };
      };
    };
    oil-git-status.enable = true;
  };

  keymaps = [
    # ──── Flash ────
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "s";
      action.__raw = "function() require('flash').jump() end";
      options = {
        silent = true;
        desc = "Flash jump";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "S";
      action.__raw = "function() require('flash').treesitter() end";
      options = {
        silent = true;
        desc = "Flash treesitter";
      };
    }
    {
      mode = "o";
      key = "r";
      action.__raw = "function() require('flash').remote() end";
      options = {
        silent = true;
        desc = "Flash remote";
      };
    }
    {
      mode = [
        "o"
        "x"
      ];
      key = "R";
      action.__raw = "function() require('flash').treesitter_search() end";
      options = {
        silent = true;
        desc = "Flash treesitter search";
      };
    }
    {
      mode = "c";
      key = "<C-s>";
      action.__raw = "function() require('flash').toggle() end";
      options = {
        silent = true;
        desc = "Toggle flash search";
      };
    }
  ];
}
