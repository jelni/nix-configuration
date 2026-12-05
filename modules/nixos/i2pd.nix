{
  config,
  lib,
  pkgs,
  ...
}:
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
        sam.port = 7656;
        upnp.enabled = true;
      };
    };

    monero.extraConfig = "tx-proxy=i2p,localhost:${toString config.services.i2pd.settings.sam.port},disable_noise";
    qbittorrent.serverConfig.BitTorrent.Session.I2P.Enabled = true;
  };

  systemd.services.qbittorrent = {
    after = [ "i2pd.service" ];

    preStart = ''
      while ! ${lib.getExe pkgs.netcat} -z localhost ${toString config.services.i2pd.settings.sam.port}; do
        sleep 1
      done
    '';

    requires = [ "i2pd.service" ];
  };
}
