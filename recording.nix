{ inputs, ... }:
{
  flake.modules = {
    nixos.recording =
      { pkgs, lib, ... }:
      let
        # Elgato 4K Pro ECP5 FPGA firmware, extracted from the official Windows driver.
        # The firmware service has a bug (wrong PCI class 0400 vs 0480), so we provide
        # the firmware statically via hardware.firmware instead.
        sc0710-firmware = pkgs.stdenv.mkDerivation {
          pname = "sc0710-firmware";
          version = "1.1.0.202";

          src = pkgs.fetchurl {
            url = "https://edge.elgato.com/egc/windows/drivers/4K_Pro/Elgato_4KPro_1.1.0.202.exe";
            hash = "sha256-tl+hj+AisXN5plUqkdEScuN5LPNjvBi5bVFNtWL9HnE=";
          };

          nativeBuildInputs = [ pkgs.p7zip ];

          unpackPhase = "true";

          installPhase = ''
            7z x -y -o./extracted "$src" "Final/Game_Capture_4K_Pro/SC0710.FWI.HEX"
            mkdir -p $out/lib/firmware/sc0710
            cp ./extracted/Final/Game_Capture_4K_Pro/SC0710.FWI.HEX $out/lib/firmware/sc0710/
          '';

          meta = {
            description = "Elgato 4K Pro ECP5 FPGA firmware";
            license = lib.licenses.unfreeRedistributable;
          };
        };
      in
      {
        imports = [ inputs.sc0710.nixosModules.default ];
        hardware.sc0710.enable = true;
        hardware.sc0710.enableFirmware = false; # Broken script; we provide firmware directly

        hardware.firmware = [ sc0710-firmware ];

        environment.systemPackages = with pkgs; [
          v4l-utils
          uvccapture
        ];
      };

    homeManager.recording =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          obs-studio
          hyprshot
          grim
          slurp
          jq
        ];
      };
  };
}
