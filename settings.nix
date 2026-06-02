{
  # Cursors
  cursor = {
    no_hardware_cursors = true;
  };

  # Monitors
  monitor = [
    "DP-2, 5120x1440@240, 0x0, 1, bitdepth, 10, cm, hdr"
  ];

  # HDR environment
  env = [
    "DXVK_HDR,1"
    "ENABLE_HDR_WSI,1"
  ];

  # Keybinds
  "$mainMod" = "SUPER";

  bind = [
    # Normal stuff
    "$mainMod, Q, exec, kitty"
    "$mainMod, C, killactive,"
    "$mainMod, F, fullscreen,"
    "$mainMod ALT SHIFT, M, exit"

    # Some programs I like
    "$mainMod, B, exec, zen-beta"
    "$mainMod, G, exec, steam"

    # Movement
    ''
      $mainMod, L, exec, hyprctl --batch "\
        dispatch layoutmsg focus r;\
      "
    ''
    ''
      $mainMod, H, exec, hyprctl --batch "\
        dispatch layoutmsg focus l;\
      "
    ''
    ''
      $mainMod SHIFT, L, exec,\
        hyprctl dispatch layoutmsg swapcol r
    ''
    ''
      $mainMod SHIFT, H, exec,\
        hyprctl dispatch layoutmsg swapcol l
    ''

    # Resize
    "$mainMod, Y, layoutmsg, colresize +conf"
  ];

  bindm = [
    "$mainMod, mouse:272, movewindow"
    "$mainMod, mouse:273, resizewindow"
  ];

  # Autostart
  exec-once = [
    "ashell"
  ];

  # Looks
  general = {
    layout = "scrolling";

    border_size = 3;


  };

  scrolling = {
    explicit_column_widths = "0.25, 0.5";
    focus_fit_method = 1;
  };

  decoration = {
    rounding = 10;
    rounding_power = 2;

    active_opacity = 0.95;
    inactive_opacity = 0.8;

    shadow = {
      enabled = true;
      range = 4;
      render_power = 3;
    };

    blur = {
      enabled = true;
      size = 4;
      passes = 3;

      vibrancy = 0.2000;
    };
  };

  animations = [
    "animation = windowsIn, border, 1, 10, default"
    "animation = windowsIn, border_angle, 1, 10, slide"
  ];

  misc = {
    force_default_wallpaper = 0;
    disable_hyprland_logo = true;
  };
}
