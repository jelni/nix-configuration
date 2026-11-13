{ inputs, pkgs, ... }:
{
  imports = [ inputs.nix-monitored.nixosModules.default ];

  nix.monitored = {
    enable = true;
    notify = false;

    package = pkgs.nix-monitored.overrideAttrs (_: {
      inherit (pkgs.nix) pname;
    });
  };
}
