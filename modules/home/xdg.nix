{
  config,
  osConfig,
  pkgs,
  ...
}:
{
  xdg = {
    enable = true;
    autostart.enable = true;

    mimeApps = {
      enable = true;

      defaultApplicationPackages = [
        config.programs.zed-editor.package
        pkgs.telegram-desktop
        pkgs.tutanota-desktop
        config.programs.firefox.package
        osConfig.programs.onlyoffice.package
        pkgs.loupe
        config.programs.mpv.package
        pkgs.file-roller
      ];
    };
  };
}
