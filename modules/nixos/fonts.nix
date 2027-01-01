{ pkgs, ... }: {
  fonts.packages = with pkgs; [
    corefonts
    inter
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    noto-fonts
    ocr-a
    vista-fonts
  ];
}
