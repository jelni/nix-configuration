{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    google-chrome
    kdePackages.dragon
    naps2
    stremio-linux-shell
    telegram-desktop
  ];
}
