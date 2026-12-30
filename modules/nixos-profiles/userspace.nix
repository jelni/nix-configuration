{ flake, ... }:
{
  imports = with flake.nixosModules; [
    dreamweaver-nfs-mount
    flatpak
    fonts
    gnome
    gpu-screen-recorder
    halloy
    nautilus-open-any-terminal
    obs-studio
    pl-workman
    plymouth-hackerspace-zyrardow
    podman
    steam
    user-guest
    userspace-packages
    vscode
  ];
}
