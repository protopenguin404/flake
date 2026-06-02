{ ... }:
{
  flake.modules.nixos.vpn =
    { config, pkgs, ... }:
    {
      # Mullvad VPN — managed daemon with GUI
      services.mullvad-vpn = {
        enable = true;
        package = pkgs.mullvad-vpn;
      };

      # Tor — SOCKS proxy on 127.0.0.1:9050
      services.tor = {
        enable = true;
        client.enable = true;
      };

      environment.systemPackages = with pkgs; [
        wireguard-tools
        proton-vpn
        torsocks
      ];

      networking.firewall.allowedUDPPorts = [ 51820 ];

      # ProtonVPN via WireGuard — uncomment after adding private key to sops:
      #   1. Download WireGuard config from https://account.protonvpn.com/downloads
      #   2. sops secrets/secrets.yaml   (add protonvpn_wg_key field)
      #   3. Uncomment the block below and fill in server details
      #
      # sops.secrets.protonvpn-wg-key.sopsFile = ../secrets/secrets.yaml;
      #
      # networking.wg-quick.interfaces.protonvpn = {
      #   address = [ "10.2.0.2/32" ];
      #   dns = [ "10.2.0.1" ];
      #   privateKeyFile = config.sops.secrets.protonvpn-wg-key.path;
      #   peers = [{
      #     publicKey = "<server-public-key>";
      #     endpoint = "<server>:51820";
      #     allowedIPs = [ "0.0.0.0/0" "::/0" ];
      #   }];
      # };
    };
}
