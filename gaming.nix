{
  flake.modules = {
    nixos.gaming =
      { pkgs, ... }:
      {
        programs.steam = {
          enable = true;
          remotePlay.openFirewall = true;
          dedicatedServer.openFirewall = true;
          localNetworkGameTransfers.openFirewall = true;
          protontricks.enable = true;
          extraCompatPackages = [ pkgs.proton-ge-bin ];
          gamescopeSession = {
            enable = true;
            env = {
              DXVK_HDR = "1";
              ENABLE_HDR_WSI = "1";
            };
          };
        };

        programs.gamescope = {
          enable = true;
          capSysNice = true;
        };

        programs.gamemode.enable = true;
      };

    homeManager.gaming =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          r2modman
          prismlauncher
        ];
      };
  };
}
