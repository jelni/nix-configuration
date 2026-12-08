{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.podman-compose ];

  networking.firewall.interfaces."podman*" = {
    allowedUDPPorts = [ 53 ];
    allowedTCPPorts = [ 53 ];
  };

  systemd.timers.podman-auto-update.wantedBy = [ "timers.target" ];

  virtualisation = {
    containers.containersConf.settings.engine.compose_warning_logs = false;

    podman = {
      enable = true;
      autoPrune.enable = true;
      dockerCompat = true;
    };
  };
}
