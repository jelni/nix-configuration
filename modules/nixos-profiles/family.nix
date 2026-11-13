{ flake, ... }:
{
  imports = with flake.nixosModules; [
    auto-update
    distributed-builds
    family-packages
    locale-pl
    mutable-users
    plasma
    sane
  ];
}
