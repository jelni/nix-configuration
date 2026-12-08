{ config, inputs, ... }: {
  networking.firewall.allowedTCPPorts = [ 18080 ];

  services = {
    caddy.virtualHosts."xmr.jel.gay".extraConfig =
      "reverse_proxy :${toString config.services.monero.rpc.port}";

    monero = {
      enable = true;
      banlist = "${inputs.monero-banlist}/block.txt";
      dataDir = "/srv/monero";

      extraConfig = ''
        enable-dns-blocklist=1
        p2p-use-ipv6=1
        public-node=1
      '';

      limits.threads = 1;
      prune = true;
      rpc.restricted = true;
    };
  };
}
