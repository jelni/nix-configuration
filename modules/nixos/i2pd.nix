{ config, pkgs, ... }:
let
  sam = config.services.i2pd.proto.sam;
in
{
  services = {
    i2pd = {
      enable = true;

      settings = {
        bandwidth = 1024;

        http = {
          address = "0.0.0.0";
          strictheaders = false;
        };

        ipv6 = true;
        upnp.enabled = true;
      };
    };

    monero.extraConfig = "tx-proxy=i2p,${sam.address}:${toString sam.port},disable_noise";
    qbittorrent.serverConfig.BitTorrent.Session.I2P.Enabled = true;
  };

  systemd.services.qbittorrent = {
    after = [ "i2pd.service" ];
    path = [ pkgs.netcat ];

    preStart = ''
      while ! nc -z ${sam.address} ${toString sam.port}; do
        sleep 1
      done
    '';

    requires = [ "i2pd.service" ];
  };
}
