{ pkgs, ... }: {
  programs.onlyoffice = {
    enable = true;
    package = pkgs.euro-office-desktopeditors;
  };
}
