{
  config,
  ...
}:
let
  meta = config.flake.meta;
in
{
  flake.modules = {
    nixos.office = {
      # ProtonMail Bridge — user systemd service for local IMAP/SMTP
      services.protonmail-bridge = {
        enable = true;
        logLevel = "info";
      };
    };

    homeManager.office =
      { pkgs, ... }:
      {
        # Email account — ProtonMail via Bridge
        accounts.email = {
          maildirBasePath = "Maildir";

          accounts.protonmail = {
            address = meta.owner.email;
            realName = meta.owner.name;
            userName = meta.owner.email;
            primary = true;
            passwordCommand = "pass show email/protonmail-bridge";

            imap = {
              host = "127.0.0.1";
              port = 1143;
              tls.enable = false;
            };

            smtp = {
              host = "127.0.0.1";
              port = 1025;
              tls.enable = false;
            };

            maildir.path = "protonmail";

            neomutt = {
              enable = true;
              extraMailboxes = [
                "Sent"
                "Drafts"
                "Trash"
                "Spam"
                "Archive"
              ];
            };

            mbsync = {
              enable = true;
              create = "both";
              expunge = "both";
              extraConfig.account = {
                AuthMechs = "LOGIN";
                TLSType = "None";
              };
            };

            msmtp = {
              enable = true;
              extraConfig = {
                auth = "login";
                tls = "off";
              };
            };
          };
        };

        programs = {
          neomutt = {
            enable = true;
            vimKeys = true;
            sidebar = {
              enable = true;
              width = 30;
            };
            settings = {
              mail_check_stats = "yes";
              mail_check_stats_interval = "60";
            };
          };

          mbsync.enable = true;
          msmtp.enable = true;
        };

        # Periodic mail sync — every 5 minutes
        services.mbsync = {
          enable = true;
          frequency = "*:0/5";
        };

        home.packages = with pkgs; [
          libreoffice-qt6
        ];
      };
  };
}
