{
  plugins = {
    lualine = {
      enable = true;
      settings = {
        sections = {
          lualine_a = [ "mode" ];
          lualine_b = [
            "branch"
            "diff"
            "diagnostics"
          ];
          lualine_c = [ "filename" ];
          lualine_x = [
            {
              __unkeyed-1.__raw = ''
                function()
                  local reg = vim.fn.reg_recording()
                  if reg ~= "" then
                    return "recording @" .. reg
                  end
                  return ""
                end
              '';
            }
            "encoding"
            "fileformat"
            "filetype"
          ];
          lualine_y = [ "progress" ];
          lualine_z = [ "location" ];
        };
      };
    };

    noice = {
      enable = true;
      settings = {
        lsp.override = {
          "vim.lsp.util.convert_input_to_markdown_lines" = true;
          "vim.lsp.util.stylize_markdown" = true;
          "cmp.entry.get_documentation" = true;
        };
        presets = {
          bottom_search = true;
          command_palette = true;
          long_message_to_split = true;
          lsp_doc_border = true;
        };
        routes = [
          {
            view = "mini";
            filter = {
              event = "msg_showmode";
            };
          }
        ];
      };
    };

    notify.enable = true;
    nui.enable = true;

    fidget.enable = true;

    colorizer.enable = true;
  };

  autoCmd = [
    {
      event = [
        "RecordingEnter"
        "RecordingLeave"
      ];
      callback.__raw = ''
        function()
          vim.defer_fn(function()
            require("lualine").refresh()
          end, 50)
        end
      '';
    }
  ];
}
