{ flake, ... }:
{
  imports = with flake.nixosModules; [
    appimage
    auto-update
    dhcpcd
    distributed-builds
    exfat
    gvfs
    location
    pipewire
    printing
    srvos-userspace
    udev
    udisks2
    utilities-packages
  ];
}
