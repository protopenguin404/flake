{
  config,
  ...
}:
let
  meta = config.flake.meta;
in
{
  flake.modules = {
    nixos.session = {
      # No display manager — login via getty, dispatch from fish login shell
      services.xserver.displayManager.lightdm.enable = false;

      # Seat daemon for unprivileged access to input/DRM devices
      services.seatd.enable = true;
      users.users.${meta.owner.username}.extraGroups = [ "seat" ];
    };

    homeManager.session = {
      programs.fish.loginShellInit = ''
        # Auto-start compositor based on which TTY we logged into
        #   tty1 → Hyprland (via UWSM)
        if test -z "$WAYLAND_DISPLAY" -a -z "$DISPLAY"
          switch (tty)
            case /dev/tty1
              if uwsm check may-start
                exec uwsm start hyprland-uwsm.desktop
              end
          end
        end
      '';
    };
  };
}
