{
  flake.modules = {
    nixos.hyprland = {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
      };
    };

    homeManager.hyprland = {pkgs, ...}: {
      home.packages = with pkgs; [
        hyprpaper
        hyprpicker
        hyprcursor
        ashell
      ];

      wayland.windowManager.hyprland = {
        enable = true;
        xwayland.enable = true;
        systemd.enable = false; # Conflicts with UWSM — UWSM manages graphical-session.target
        settings = import ./_hyprland/settings.nix;
      };
    };
  };
}
