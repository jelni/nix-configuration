{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.podman-compose ];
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
