{
  services = {
    caddy.virtualHosts."home.jel.gay".extraConfig = "reverse_proxy :8123";

    home-assistant = {
      enable = true;

      config = {
        default_config = { };
        homeassistant.unit_system = "metric";
        http = { };

        scrape = [
          {
            resource = "https://walt.is/";

            sensor = [
              {
                name = "Walt waitlist";
                select = "#__NEXT_DATA__";
                value_template = "{{ (value | from_json).props.pageProps.waitlistCount }}";
                state_class = "measurement";
              }
            ];
          }
        ];
      };

      extraComponents = [
        "hue"
        "ipp"
        "qbittorrent"
      ];
    };
  };
}
