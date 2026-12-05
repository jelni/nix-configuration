{ flake, ... }:
{
  imports = with flake.nixosModules; [
    appimage
    dhcpcd
    gvfs
    location
    onlyoffice
    pipewire
    printing
    srvos-userspace
    udev
    udisks2
  ];
}
