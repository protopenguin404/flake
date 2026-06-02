{ config, ... }:
let
  meta = config.flake.meta;
in
{
  flake.modules.nixos.core =
    {
      pkgs,
      lib,
      ...
    }:
    {
      # Bootloader
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      # Networking
      networking.networkmanager.enable = true;
      networking.networkmanager.dns = "systemd-resolved";

      # DNS — systemd-resolved with public fallback servers
      # Fixes intermittent resolution failures in nix fetchers, cargo, curl
      services.resolved = {
        enable = true;
        fallbackDns = [
          "1.1.1.1"
          "1.0.0.1"
          "8.8.8.8"
          "8.8.4.4"
        ];
        dnssec = "allow-downgrade";
      };

      # Timezone + Locale
      time.timeZone = "America/Chicago";
      i18n.defaultLocale = "en_US.UTF-8";
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Nix settings
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Base system packages
      environment.systemPackages = with pkgs; [
        curl
        wget
        vim
        git
        home-manager
        keymapp
        optnix
        ffmpeg
        mpv
      ];

      # Enable docker
      virtualisation.docker.enable = true;

      # Unfree predicate
      nixpkgs.config = {
        allowUnfreePredicate =
          pkg:
          builtins.elem (lib.getName pkg) [
            "claude-code"
            "claude-mergetool"
            "claude-code-router"
            "nvidia-x11"
            "nvidia-settings"
            "steam"
            "steam-original"
            "steam-unwrapped"
            "steam-run"
            "keymapp"
            "sc0710-firmware"
          ];
      };
      hardware = {
        bluetooth = {
          enable = true;
          powerOnBoot = true;
          settings = {
            General = {
              Experimental = true;
              FastConnectable = true;
            };
            Policy = {
              AutoEnable = true;
            };
          };
        };
        keyboard = {
          zsa = {
            enable = true;
          };
        };
      };
    };
}
