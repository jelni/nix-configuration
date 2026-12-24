{ config, ... }: {
  services = {
    apcupsd.enable = true;

    prometheus = {
      exporters.apcupsd.enable = config.services.prometheus.enable;

      scrapeConfigs = [
        {
          job_name = "apcupsd";

          static_configs =
            let
              apcupsd = config.services.prometheus.exporters.apcupsd;
            in
            [ { targets = [ "${apcupsd.listenAddress}:${toString apcupsd.port}" ]; } ];
        }
      ];
    };
  };
}
