{ flake, ... }:
{
  imports = with flake.nixosModules; [
    appimage
    dhcpcd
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
