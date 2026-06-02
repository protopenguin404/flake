{
  plugins.which-key = {
    enable = true;
    settings = {
      delay = 200;
      icons.mappings = false;
      spec = [
        {
          __unkeyed-1 = "<leader>t";
          group = "Terminal";
        }
        {
          __unkeyed-1 = "<leader>h";
          group = "Harpoon";
        }
      ];
    };
  };

  keymaps = [
    # ──── General ────
    { # Clear highlight
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
      options = {
        silent = true;
        desc = "Clear search";
      };
    }
    { # Append semicolon
      mode = "n";
      key = "<leader>;";
      action.__raw = ''
        function()
          local line = vim.api.nvim_get_current_line()
          if line:sub(-1) ~= ";" then
            vim.api.nvim_set_current_line(line .. ";")
          end
        end
      '';
      options = {
        silent = true;
        desc = "Append semicolon";
      };
    }
    { # Fold
      mode = "n";
      key = "<leader>z";
      action = "za";
      options = {
        silent = true;
        desc = "Toggle fold";
      };
    }

    # ──── Window Navigation ────
    { # Window left
      mode = "n";
      key = "<C-h>";
      action = "<C-w>h";
      options = {
        silent = true;
        desc = "Window left";
      };
    }
    { # Window right
      mode = "n";
      key = "<C-l>";
      action = "<C-w>l";
      options = {
        silent = true;
        desc = "Window right";
      };
    }
    { # Window up
      mode = "n";
      key = "<C-k>";
      action = "<C-w>k";
      options = {
        silent = true;
        desc = "Window up";
      };
    }
    { # Window down
      mode = "n";
      key = "<C-j>";
      action = "<C-w>j";
      options = {
        silent = true;
        desc = "Window down";
      };
    }
    { # Window left
      mode = "i";
      key = "<C-h>";
      action = "<C-o><C-w>h";
      options = {
        silent = true;
        desc = "Window left";
      };
    }
    { # Window right 
      mode = "i";
      key = "<C-l>";
      action = "<C-o><C-w>l";
      options = {
        silent = true;
        desc = "Window right";
      };
    }
    { # Window up
      mode = "i";
      key = "<C-k>";
      action = "<C-o><C-w>k";
      options = {
        silent = true;
        desc = "Window up";
      };
    }
    { # Window down
      mode = "i";
      key = "<C-j>";
      action = "<C-o><C-w>j";
      options = {
        silent = true;
        desc = "Window down";
      };
    }

    # ──── Find (Telescope) ────
    {
      mode = "n";
      key = "<leader>f";
      action = "<cmd>Oil<CR>";
      options = {
        silent = true;
        desc = "Oil";
      };
    }
    {
      mode = "n";
      key = "<leader>g";
      action = "<cmd>Telescope live_grep<CR>";
      options = {
        silent = true;
        desc = "Live grep";
      };
    }
    
    # ──── Terminal ────
    {
      mode = "n";
      key = "<leader>t";
      action = "<cmd>ToggleTerm<CR>";
      options = {
        silent = true;
        desc = "Toggle terminal";
      };
    }
    {
      mode = "v";
      key = "<leader>t";
      action = "<cmd>ToggleTermSendVisualSelection<CR>";
      options = {
        silent = true;
        desc = "Send selection";
      };
    }

    # Terminal mode: Ctrl+q enters normal mode for scrollback
    # Esc is left free for fish vi-mode at the prompt
    {
      mode = "t";
      key = "<C-q>";
      action = "<C-\\><C-n>";
      options = {
        silent = true;
        desc = "Terminal normal mode";
      };
    }
    # Terminal mode: window navigation
    {
      mode = "t";
      key = "<C-h>";
      action = "<C-\\><C-n><C-w>h";
      options = {
        silent = true;
        desc = "Window left";
      };
    }
    {
      mode = "t";
      key = "<C-l>";
      action = "<C-\\><C-n><C-w>l";
      options = {
        silent = true;
        desc = "Window right";
      };
    }
    {
      mode = "t";
      key = "<C-k>";
      action = "<C-\\><C-n><C-w>k";
      options = {
        silent = true;
        desc = "Window up";
      };
    }
    {
      mode = "t";
      key = "<C-j>";
      action = "<C-\\><C-n><C-w>j";
      options = {
        silent = true;
        desc = "Window down";
      };
    }

    # ──── Harpoon ────
    {
      mode = "n";
      key = "<leader>ha";
      action.__raw = "function() require('harpoon'):list():add() end";
      options = {
        silent = true;
        desc = "Add file";
      };
    }
    {
      mode = "n";
      key = "<leader>hh";
      action.__raw = "function() require('harpoon').ui:toggle_quick_menu(require('harpoon'):list()) end";
      options = {
        silent = true;
        desc = "Toggle menu";
      };
    }
    {
      mode = "n";
      key = "<leader>h1";
      action.__raw = "function() require('harpoon'):list():select(1) end";
      options = {
        silent = true;
        desc = "File 1";
      };
    }
    {
      mode = "n";
      key = "<leader>h2";
      action.__raw = "function() require('harpoon'):list():select(2) end";
      options = {
        silent = true;
        desc = "File 2";
      };
    }
    {
      mode = "n";
      key = "<leader>h3";
      action.__raw = "function() require('harpoon'):list():select(3) end";
      options = {
        silent = true;
        desc = "File 3";
      };
    }
    {
      mode = "n";
      key = "<leader>h4";
      action.__raw = "function() require('harpoon'):list():select(4) end";
      options = {
        silent = true;
        desc = "File 4";
      };
    }
  ];
}
