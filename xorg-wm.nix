{
  config,
  inputs,
  ...
}:
let
  meta = config.flake.meta;
in
{
  flake.modules = {
    nixos.xorg-wm =
      { ... }:
      {
        services.xserver = {
          enable = true;
          windowManager.i3.enable = true;
        };

        # Use LightDM for simple graphical login on X11 hosts
        services.displayManager.defaultSession = "none+i3";
      };

    homeManager.xorg-wm =
      { pkgs, ... }:
      {
        xsession.windowManager.i3 = {
          enable = true;
          config = {
            modifier = "Mod4"; # Super key, matches Hyprland convention
            terminal = "kitty";
            keybindings =
              let
                mod = "Mod4";
              in
              {
                "${mod}+Return" = "exec kitty";
                "${mod}+q" = "exec kitty";
                "${mod}+c" = "kill";
                "${mod}+f" = "fullscreen toggle";
                "${mod}+h" = "focus left";
                "${mod}+l" = "focus right";
                "${mod}+j" = "focus down";
                "${mod}+k" = "focus up";
                "${mod}+Shift+h" = "move left";
                "${mod}+Shift+l" = "move right";
                "${mod}+Shift+j" = "move down";
                "${mod}+Shift+k" = "move up";
                "${mod}+1" = "workspace number 1";
                "${mod}+2" = "workspace number 2";
                "${mod}+3" = "workspace number 3";
                "${mod}+4" = "workspace number 4";
                "${mod}+5" = "workspace number 5";
                "${mod}+Shift+1" = "move container to workspace number 1";
                "${mod}+Shift+2" = "move container to workspace number 2";
                "${mod}+Shift+3" = "move container to workspace number 3";
                "${mod}+Shift+4" = "move container to workspace number 4";
                "${mod}+Shift+5" = "move container to workspace number 5";
                "${mod}+Alt+Shift+m" = "exit";
              };
            bars = [
              {
                position = "top";
                statusCommand = "i3status";
              }
            ];
          };
        };

        home.packages = with pkgs; [
          i3status
          dmenu
        ];
      };
  };
}
