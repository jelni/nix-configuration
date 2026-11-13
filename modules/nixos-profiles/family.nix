{ flake, ... }:
{
  imports = with flake.nixosModules; [
    auto-update
    family-packages
    locale-pl
    mutable-users
    plasma
    sane
  ];
}
