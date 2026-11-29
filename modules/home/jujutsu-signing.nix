{
  programs.jujutsu.settings = {
    revsets.git-sign-on-push = "~signed()";

    signing = {
      backend = "ssh";
      behavior = "drop";
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIeyqBh/je0A8dMXB0m9jxZ0nBWHc5Hj+dFmFBiT5Mdw";
    };
  };
}
