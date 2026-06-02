{
  flake.modules.homeManager.fonts = {pkgs, ...}: {
    home.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.fantasque-sans-mono
      nerd-fonts.hurmit
      nerd-fonts.daddy-time-mono
    ];
  };
}
