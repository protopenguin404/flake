{ config, ... }:
let
  meta = config.flake.meta;
in
{
  flake.modules.homeManager.dev-tools =
    { pkgs, lib, ... }:
    let
      wine = pkgs.wineWowPackages.stagingFull;

      vkd3d-proton-dlls = pkgs.stdenv.mkDerivation {
        pname = "vkd3d-proton-dlls";
        version = "2.14.1";
        src = pkgs.fetchurl {
          url = "https://github.com/HansKristian-Work/vkd3d-proton/releases/download/v2.14.1/vkd3d-proton-2.14.1.tar.zst";
          hash = "sha256-rHDM/gHWELUcpnoKROTyT12inGZfrMDC+vR+CBjSMWg=";
        };
        nativeBuildInputs = [ pkgs.zstd ];
        unpackPhase = "tar --zstd -xf $src";
        installPhase = ''
          mkdir -p $out
          cp -r vkd3d-proton-2.14.1/* $out/
        '';
      };

      cinebench2026-data = pkgs.fetchzip {
        url = "https://mx-app-blob-prod.maxon.net/mx-package-production/website/windows/maxon/cinebench/Cinebench2026_win_x86_64.zip";
        hash = "sha256-w/tiuvPdjLQKS8HGwu+GD9Wf9jYE2BtYzuFxd3+fQ8Q=";
        stripRoot = false;
      };

      cinebench2026 = pkgs.writeShellScriptBin "cinebench2026" ''
        export WINEPREFIX="''${WINEPREFIX:-$HOME/.local/share/wineprefixes/cinebench2026}"
        export WINEDLLOVERRIDES="d3d12=n;d3d12core=n"
        mkdir -p "$WINEPREFIX"

        # Install vkd3d-proton DLLs on first run
        if [ ! -f "$WINEPREFIX/.vkd3d-proton-installed" ]; then
          ${wine}/bin/wineboot -u
          cp -f ${vkd3d-proton-dlls}/x64/d3d12.dll "$WINEPREFIX/drive_c/windows/system32/"
          cp -f ${vkd3d-proton-dlls}/x64/d3d12core.dll "$WINEPREFIX/drive_c/windows/system32/"
          touch "$WINEPREFIX/.vkd3d-proton-installed"
        fi

        exec ${wine}/bin/wine ${cinebench2026-data}/Cinebench.exe "$@"
      '';
    in
    {
      home.packages = with pkgs; [
        # CLI utilities
        docker
        fd
        ripgrep
        ripgrep-all
        lazygit
        clock-rs
        fastfetch
        btop
        wl-clipboard
        wiremix
        wally-cli
        rpiboot
        rpi-imager

        # Claude
        claude-code
        claude-mergetool
        claude-code-router

        # Graphics
        gimp
        vlc

        # Wine + benchmarks
        wineWowPackages.stagingFull
        winetricks
        cinebench2026
      ];

      services.wl-clip-persist = {
        enable = true;
        clipboardType = "regular";
      };

      programs = {
        git = {
          enable = true;
          settings = {
            user.name = meta.owner.name;
            user.email = meta.owner.email;
          };
        };

        lazygit.enable = true;

        yazi.enable = true;
      };
    };
}
