{ inputs, ... }:
{
  flake.modules.homeManager.browser =
    { config, lib, pkgs, ... }:
    let
      zenDir = "${config.xdg.configHome}/zen";
    in
    {
      imports = [
        inputs.zen-browser.homeModules.default
      ];

      # Let sine mods handle browser theming — Stylix CSS conflicts with icons.
      stylix.targets.zen-browser.enable = false;

      programs.zen-browser = {
        enable = true;
        profiles.default = {
          sine.enable = true;
          sine.mods = [
            "Nebula"
            "Arc-2.0"
            "ZenLeap"
          ];
          settings = {
            # Sine engine auto-updater deletes chrome/utils/ and chrome/JS/
            # then tries to re-download them from GitHub. If the download fails
            # (404, offline, rate limit), the engine is bricked until next rebuild.
            # Nix manages the engine version — disable the self-updater.
            "sine.engine.auto-update" = false;
            # Also disable mod auto-updates since Nix manages the mod list.
            "sine.auto-updates" = false;
          };
        };
      };

      # Zen overwrites HM's read-only profiles.ini symlink on every launch,
      # so force HM to always replace it on rebuild.
      home.file."${zenDir}/profiles.ini".force = lib.mkForce true;

      # After HM deploys sine files to "default/" and symlinks profiles.ini:
      # 1. Migrate existing profile data from any random-prefix dir into "default/"
      # 2. Replace the read-only symlink with a writable copy so Zen can update it
      #    in place instead of creating a new random-prefix profile every launch.
      home.activation.zenSineFixup = lib.hm.dag.entryBetween
        [ "zen-sine-mods-default" ]
        [ "writeBoundary" ]
        ''
          ZEN_DIR="${zenDir}"
          TARGET="$ZEN_DIR/default"

          # Migrate data from random-prefix profile dirs into the HM-managed "default/"
          for dir in "$ZEN_DIR"/*/prefs.js; do
            PROFILE_DIR="$(dirname "$dir")"
            if [ "$(basename "$PROFILE_DIR")" != "default" ]; then
              # Skip if browser is running on this profile
              if [ -e "$PROFILE_DIR/lock" ]; then
                echo "zen-sine: Cannot migrate — close Zen Browser first" >&2
                continue
              fi
              $VERBOSE_ECHO "zen-sine: Migrating profile data from $(basename "$PROFILE_DIR") to default/"
              cp -a -n "$PROFILE_DIR"/. "$TARGET"/ 2>/dev/null || true
              rm -rf "$PROFILE_DIR"
            fi
          done

          # Replace the read-only profiles.ini symlink with a writable copy
          PROFILES_INI="$ZEN_DIR/profiles.ini"
          if [ -L "$PROFILES_INI" ]; then
            CONTENT="$(cat "$PROFILES_INI")"
            rm "$PROFILES_INI"
            printf '%s\n' "$CONTENT" > "$PROFILES_INI"
            $VERBOSE_ECHO "zen-sine: Made profiles.ini writable"
          fi
        '';
    };
}
