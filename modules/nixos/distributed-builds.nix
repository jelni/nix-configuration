{
  lix.buildMachines.machines.dreamweaver = {
    system-types = [ "x86_64-linux" ];
    uri = "ssh-ng://remotebuild@dreamweaver";
  };

  nix = {
    distributedBuilds = true;
    settings.builders-use-substitutes = true;
  };
}
