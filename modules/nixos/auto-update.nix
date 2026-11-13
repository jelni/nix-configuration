{
  config,
  hostName,
  lib,
  pkgs,
  ...
}:
{
  systemd = {
    services.auto-update = {
      after = [ "network-online.target" ];
      path = [ pkgs.git ];

      script =
        let
          nix = lib.getExe pkgs.nix;
        in
        ''
          current=$(${
            lib.escapeShellArgs [
              (lib.getExe' pkgs.uutils-coreutils "uutils-readlink")
              "--canonicalize"
              "/run/current-system"
            ]
          })

          echo "current: $current"

          flake=$(${
            lib.escapeShellArgs [
              nix
              "flake"
              "metadata"
              "--json"
              "--refresh"
              "github:jelni/nix-configuration"
            ]
          } | ${
            lib.escapeShellArgs [
              (lib.getExe pkgs.jq)
              "--raw-output"
              ".url"
            ]
          })

          target=$(${
            lib.escapeShellArgs [
              nix
              "eval"
              "--raw"
            ]
          } "$flake#nixosConfigurations."${lib.escapeShellArg hostName}".config.system.build.toplevel.outPath")

          echo "target: $target"

          if [ "$current" != "$target" ]; then
            ${
              lib.escapeShellArgs (
                [
                  (lib.getExe pkgs.nixos-rebuild)
                  "boot"
                ]
                + lib.optionals config.nix.distributedBuilds [
                  "--max-jobs"
                  0
                ]
                + [
                  "--flake"
                ]
              )
            } "$flake"
          fi
        '';

      serviceConfig.Type = "oneshot";
      wants = [ "network-online.target" ];
    };

    timers.auto-update = {
      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
      };

      wantedBy = [ "timers.target" ];
    };
  };
}
